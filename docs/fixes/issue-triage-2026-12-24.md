# Triage de issues abiertos de GitHub — 2026-12-24

**Base verificada:** `dev` @ `fc67a54e` (igual que `origin/dev`). El árbol de trabajo tiene
cambios sin commitear de dos corridas previas (`link-existing-movement-to-new-debt` y
`fix-captura-duplicado-ventana`); ninguno de esos cambios cierra los issues de este triage.
La primera parte de este documento es el triage de solo lectura del cierre del día; al final
se registra la ejecución iniciada después del reporte nuevo con video.

## Actualización 2026-12-24 — reporte nuevo con video y primeras correcciones

CamiiloAF agregó en #44 un [video](https://github.com/CamiiloAF/billetudo/issues/44#issuecomment-8036467215)
con este reporte: «Falla en algunas ocasiones al presionar la "," y se cierra el teclado y no
permite poner el número que quiero.» Lo llamamos **44-G**.

### 44-G · La coma del monto cierra el teclado y pierde centavos (S) — corregido

**Qué pasa en el video (Nuevo pago programado, cuenta COP).** Se teclea `555`, se pulsa la coma
(se ve `$555,`), y al teclear el siguiente dígito (`6`) el campo se colapsa y queda `$556`; no se
puede escribir `$555,6`.

**Causa raíz.** En `ScheduledPaymentFormCubit.amountChanged`, el entero que reporta el keypad se
guardaba en `amountText` con `MoneyFormatter.currencyDecimals`, que para COP es **0**:
`55560` minor → `"556"` (redondeado). Al reconstruir, el campo volvía a parsear `amountText`
como `55600`, distinto de los `55560` que acababa de emitir (`_lastEmitted`); su
`didUpdateWidget` lo tomaba como reset externo y hacía `_expanded = false` + buffer nuevo. El
mismo `currencyDecimals` se usaba al cargar una plantilla o el puente desde Transacciones, así
que también podía perder centavos al abrirla.

**Fix.** `ScheduledPaymentFormCubit` usa ahora `_amountTextFor` →
`MoneyFormatter.displayDecimals` (0 decimales para COP entero, 2 en cuanto hay centavos) en
`amountChanged`, `load` y `loadFromBridge`. El texto conserva exactamente el `amountMinor` que
reportó el keypad; el widget ya no se resetea ni colapsa. Tests nuevos en
`scheduled_payment_form_cubit_test.dart` (555,60 → `parseMinor` 55560; `loadFromBridge` lo
conserva) y en `scheduled_payment_editable_amount_field_test.dart` (el round-trip de estado
mantiene `$555,6` y el `NumericKeypad` sigue visible).

### 44-F · Evaluar la operación pendiente al confirmar/colapsar (S/M) — corregido

- **Transacciones:** `TransactionFormCubit.fieldBlurred()` liquida con
  `amountEqualsPressed()` antes de ocultar el teclado (cubre el chevron y el check del keypad);
  `submit()` lo hace antes de validar/guardar, de modo que el check del header guarda
  `1.300.000` y no `300.000`. `TransactionFormPage._handleSave` liquida y usa `cubit.state`
  antes del puente de fecha futura (que también lee el monto).
- **Pagos programados:** nuevo `ScheduledPaymentAmountFieldController`, que el padre usa para
  liquidar el buffer local del campo antes de su propio Guardar/Confirmar. Se engancha en la
  cabecera de `ScheduledPaymentFormPage`, en `ScheduledPaymentAmountFixedZone` y en
  `ConfirmationSheetFields` (que ahora delega en un wrapper stateful para conservar el
  controller); la Confirmar del sheet y el check/chevron del propio campo liquidan primero.
  `_collapse()` evalúa la operación pendiente antes de colapsar y el controller expone
  `settlePendingOperation()` para el padre.
- **Tests:** `transaction_form_cubit_test.dart` (fieldBlurred + submit);
  `scheduled_payment_editable_amount_field_test.dart` (check, chevron, controller);
  `scheduled_payment_form_page_test.dart` (check del header);
  `confirmation_sheet_pieces_test.dart` (Confirmar del sheet). El ejemplo del reporte
  (`1.000.000 + 300.000` → `130000000` minor) está cubierto en los niveles de cubit, campo y
  página/sheet.

### #17 · Fecha de fin fantasma al pasar a pago único — corregido

- `ScheduledPaymentDraft.validated()` ignora y normaliza `endDate` a `null` cuando la
  frecuencia es `once` (ya no valida un campo que no existe en ese modo; solo las repetibles
  tienen fecha de fin).
- `ScheduledPaymentFormCubit.frequencyChanged(once)` limpia `endDate` (y `copyWith` limpia el
  failure anterior), así que el valor oculto no puede bloquear el guardado.
- Tests: `scheduled_payment_draft_test.dart` (once con `endDate` anterior → `Right` con
  `endDate == null`) y `scheduled_payment_form_cubit_test.dart` (limpieza del estado y submit
  mensual→único que guarda con `endDate` nulo).

### Verificación de esta primera tanda

- `flutter analyze` focalizado (lib de scheduled_payments, cubits/página de transaction form,
  tests tocados): **sin issues**.
- `flutter test` focalizado de los archivos nuevos y de los 3 conjuntos de tests (98 + 32
  verdes en las corridas dirigidas), más la suite completa de `scheduled_payments` y los tests
  del formulario de Transacciones: **629 verdes, 1 fallo preexistente sensible a la fecha**
  (`watchScheduledPaymentDetail ... cursor futuro no materializa nada`: `nextDate = 2026-12-01`,
  ya pasada el 2026-12-24; mismo hallazgo colateral del triage inicial).
- Siguen pendientes de este paraguas: **44-A** (filtro Tipo en modo enlace), **44-B**
  (rediseño/condensación + saldo por cuenta + drawer; requiere Pencil y aprobación), **44-C**
  (hero excedido + proyección), **44-D** (avisos duplicados) y **44-E** (fecha objetivo de la
  meta). No se tocaron en esta tanda.

## Segunda tanda — 44-A y 44-D (2026-12-24)

- **44-A — filtro Tipo en modo enlace.** `TransactionsLinkMode.requiredType` now reaches
  `TransactionsSearchRow` → `openUnifiedFiltersSheet` → `UnifiedFiltersSheet`: the sheet hides
  the TIPO section, seeds the working filter with that type and `openUnifiedFiltersSheet` forces
  `types: {lockedType}` even after "Limpiar todo". Test de página en
  `transactions_page_link_mode_test.dart`. Commit `ec647c73`.
- **44-D — avisos duplicados del mismo emisor.** `NoticesCubit._resolveDuplicate` now accepts
  `sameIssuer: true` high-confidence candidates (the ones `FindDuplicateCandidates` already
  returned for authorization+settlement), and `_recompute` folds the pair into one grouped card
  with `CaptureGroupView.sameIssuer` / la leyenda nueva «Dos avisos del mismo movimiento»
  (es+en, l10n regenerado). Las dos filas siguen intactas en la base. Tests en
  `notices_cubit_test.dart` y `grouped_capture_card_test.dart`. Commit `ae0513b2`.
- **Verificación de la tanda:** `flutter analyze` limpio; `flutter test
  test/features/transactions/presentation test/features/capture` → **1117 tests, todos verdes**.
- **Bloqueo de UI:** la app Pencil está abierta pero su MCP no contestó (`get_app_state` y
  `open_document` dieron timeout de 62 s, repetido). CUA tampoco pudo leerla (falta permiso de
  Accessibility) para recuperarla. Por la regla del repo (`CLAUDE.md`: sin acceso al `.pen` la
  UI se detiene; no se implementa a ciegas contra el `.md`) **44-C, 44-E y 44-B no se
  implementaron**. Quedan pendientes de que Pencil vuelva a responder.

## Tercera tanda — 44-C, 44-E y avance de 44-B (2026-12-24)

Después de que el usuario reiniciara Pencil, el MCP volvió a responder por `execute` (lectura:
`Get` y `TakeScreenshot`). Se leyeron los frames reales `QBTVl`/`xEqbd`/`E4jMdn`/`Mnc0Q`
(metas), `jLiDL`/`CrthW`/`p32Jeg`/`IzvtF` (hero) y `XlXA8`/`s8uIq` (Movimientos).

- **44-E — fecha objetivo en Meta (commit `4323c9e8`).** Pencil `xEqbd` dice «$X al mes te
  lleva a tu meta el 15 de diciembre.»; Flutter decía «Necesitas aportar $X al mes para llegar
  a tu fecha». Se alinea el copy con fecha formateada por locale (`GoalFormat.dayMonth`) para
  insuficiente historial y no-pace; l10n es/en y 4 goldens regenerados. El estado proyectado
  conserva el copy de Pencil («A tu ritmo, llegas en marzo»).
- **44-C — hero excedido + programados (commit `82f73427`).** `BudgetProgress` gana
  `scheduledTotalMinor`/`scheduledOverageMinorIfApproved`; con `isOverspent && scheduledMinor>0`
  el hero mantiene «Excedido por» y añade una `RiskNote` de dos líneas con el total y el exceso
  si se aprueban los pagos programados. La precedencia `overspent` y el estado de riesgo no
  cambian. Tests de dominio/hero y goldens nuevos claro/oscuro.
- **44-B — avance (commit de saldos inline).** Implementado lo que faltaba de forma más
  acuciante: el saldo de cada cuenta vuelve a verse en su chip de filtro (`Efectivo ·
  $4.500,50`) con un sublabel dentro del mismo pill de 44 de alto — sin añadir una fila ni
  resucitar el carrusel retirado. `FilterChipPill` gana `secondaryLabel`; `AccountFilterChipRow`
  formatea el saldo. Tests del row y 4 goldens regenerados. **Queda pendiente la parte de
  condensar aún más el chrome y la decisión drawer**: no hay frame aprobado para eso; analizar
  propuestas con Pencil y aprobar una antes de tocar más layout. No se migró a drawer.
- **Verificación de la tanda:** `flutter analyze` limpio; suites de goals/home/budgets (1153
  verdes) y de transactions presentation/capture (1117 verdes) antes del sublabel; tras el
  sublabel, 61 tests focalizados de goldens/row verdes y analyzer limpio.

## Resultado

10 issues abiertos. **7 resueltos** se cerraron como completados, **1 se descartó** (duplicado
de un rediseño ya integrado) y **2 quedan abiertos**: #17 (arreglo parcial, un caso sigue
reproducible) y #44 (paraguas con 6 pedidos, ninguno cerrado).

| # | Título | Veredicto | Acción |
|---|---|---|---|
| #8 | Orden de los registros | Resuelto en `d7920cd3` | Cerrar — completed |
| #16 | Pago programado omitido | Resuelto en `d7920cd3` | Cerrar — completed |
| #17 | Crear pago programado | **Parcial**; el caso «cambiar a pago único» sigue fallando | **Abierto** |
| #19 | Insights | Resuelto en `d7920cd3` | Cerrar — completed |
| #20 | Recuperar pago programado | Resuelto en `d7920cd3` + `e9649470` + `33349940` | Cerrar — completed |
| #25 | Login con Apple | Resuelto en `ab72a684` | Cerrar — completed |
| #26 | FAB de movimientos | Resuelto en `ab72a684` | Cerrar — completed |
| #34 | Hoja del avatar | Resuelto en `ab72a684` (Propuesta B) | Cerrar — completed |
| #35 | Pantalla de ajustes | Descartado: duplica los node IDs obsoletos de #34 | Cerrar — not planned |
| #44 | Bugs y mejoras versión 1.1.1 | **Abierto**; 6 puntos verificados sin resolver | **Abierto** |

## Cerrados hoy — evidencia

- **#8 — Orden de los registros.** `TransactionsLocalDatasource.watchTransactions` ordena por
  `date` y desempata por `createdAt DESC` y `id ASC`
  (`lib/features/transactions/data/datasources/transactions_local_datasource.dart:143-166`).
  Las transacciones generadas por pago programado sellan `createdAt: Value(now)` en
  `_generateTransaction` (`scheduled_payment_repository_impl.dart:965-979`). Antes el empate
  se rompía por el UUID, que no tiene relación con el orden de creación. Commit `d7920cd3`.
- **#16 — Pago programado omitido.** `_activeExpr()` ahora considera resuelto un `once` si
  existe una ocurrencia `confirmed` **o** `skipped`, y solo mantiene activo un pago vinculado
  a deuda si `Debts.closedAt IS NULL`
  (`scheduled_payments_local_datasource.dart:107-137`). `ScheduledPaymentDetail.isActive`
  refleja también `linkedDebt.isClosed`. «Recuperar» sigue reviviendo la plantilla.
  Documento: `docs/dev-runs/scheduled-payment-skip-finish.md`. Commit `d7920cd3`.
- **#19 — Insights.** `HomeCubit._aiInsightKey` ahora incluye
  `state.budgetProgress?.progress` (`home_cubit.dart:118-120, 264-270`), por lo que un cambio
  de riesgo de sobregiro (p. ej. al omitir/descartar pagos programados) re-suscribe
  `WatchHomeAiInsight` y la card se recalcula en el mismo tick. Commit `d7920cd3`.
- **#20 — Recuperar pago programado.** Tres arreglos encadenados:
  `d7920cd3` hizo que `snoozeOccurrence` avance el cursor y que `undoSkipCompanion` limpie
  `snoozedToDate` (fin de la ocurrencia fantasma/doble conteo);
  `e9649470` cambió el texto «Se repite… desde» para usar `firstPaymentDate` y no el cursor
  `nextDate`; `33349940` hizo que la lista «Activos» proyecte fechas reales y pueda mostrar
  varias ocurrencias de la misma plantilla dentro de la ventana, igual que el sheet de
  Presupuestos. Docs: `fix-snooze-cursor-and-undo-skip.md`.
- **#25 — Login con Apple.** `LoginPage` deriva `isGoogleLoading`/`isAppleLoading` de
  `state.lastProvider` y `AuthSignInButtonsGroup` pinta spinner y label solo en el botón
  iniciado; nunca ambos. Commit `ab72a684` (PR #37).
- **#26 — FAB de movimientos.** `TransactionsPage` mezcla `ScrollAwareFabVisibility`, conecta
  su `fabScrollController` a la lista y envuelve el FAB en
  `ScrollAwareFab(visible: scrollAwareVisible)`, igual que Home. Test:
  `transactions_page_scroll_fab_test.dart`. Commit `ab72a684` (PR #37).
- **#34 — Hoja del avatar.** Se implementó la Propuesta B aprobada:
  `AccountSheetHeroCard`, `AccountSheetBackupCard`, `AccountSheetListCard` y el link de cerrar
  sesión; se retiraron los widgets viejos. `design-system/billetudo/pages/inicio.md` registra
  los 6 nodeId vigentes y la verificación de fidelidad. Commit `ab72a684` (PR #37).
- **#35 — Pantalla de ajustes (descartado).** Sus node IDs (`t9ImpN`, `Noi1D`, `ZjL0H`) son los
  frames viejos de la **hoja del avatar** de #34, ya reemplazados por la Propuesta B. Al
  resolver #34 se evaluó y **descartó explícitamente** tocar la pantalla «Más»; la decisión y
  el borrado de los borradores están en `design-system/billetudo/pages/inicio.md`. Se cierra
  como no planeado; un rediseño de «Más» necesitaría issue nuevo y frames vigentes.

## #17 — queda abierto: fecha de fin fantasma al pasar a pago único

La primera parte reportada sí quedó arreglada en `d7920cd3`: el error «Termina anterior al
primer pago» ahora se pinta junto al campo. Pero el comentario del 2026-12-09 sigue siendo
reproducible:

1. Frecuencia mensual, inicio hoy, «Termina» anteayer → se muestra el error (correcto).
2. Cambiar la frecuencia a **Pago único** (el campo «Termina» desaparece).
3. Guardar: no guarda y no da feedback.

Causa, verificada en código y con un `validated()` mínimo:

- `ScheduledPaymentFormState.showRecurrenceOptions` oculta el campo en `once`
  (`scheduled_payment_form_state.dart:154`; el bloque del campo está en
  `scheduled_payment_form_page.dart:367-381`).
- `frequencyChanged` solo cambia frecuencia e intervalo: **no limpia `endDate`**
  (`scheduled_payment_form_cubit.dart:275-280`).
- `_buildDraft` sigue mandando `endDate: state.endDate` (`...form_cubit.dart:462`).
- `ScheduledPaymentDraft.validated()` valida `endDate.isBefore(nextDate)` sin mirar la
  frecuencia (`scheduled_payment_draft.dart:173-180`).
- Resultado: `Left(ValidationFailure(fieldEndDate))`; el submit guarda el failure, pero el
  campo que lo mostraría está oculto → fallo silencioso exacto del reporte.

**Plan (S):**

1. En `validated()`, `endDate` solo aplica a frecuencias repetibles: para `once` se normaliza a
   `null` y no se valida.
2. En `frequencyChanged`: al pasar a `once`, limpiar `endDate` (y un `failure` cuyo campo sea
   `endDate`). Al volver a una frecuencia repetible, el campo arranca vacío.
3. Regla general para que no haya otro «campo oculto que bloquea»: todo `failedField` debe
   tener un campo visible o, si no, convertirse en error general visible.
4. Tests: `scheduled_payment_draft_test.dart` (once + endDate anterior → `Right` con
   `endDate == null`); `scheduled_payment_form_cubit_test.dart` (secuencia mensual → once →
   submit llama al caso de uso con `endDate == null`); widget test de que el error de
   `endDate` sigue apareciendo en mensual.

Aceptación: mensual con fin anterior sigue avisando; cambiar a único deja guardar sin error
oculto; el draft persiste `endDate` nulo.

## #44 — queda abierto: plan por punto

El issue paraguas mezcla 6 pedidos (4 del cuerpo + 2 de comentarios del 2026-12-09). Ninguno
está cerrado hoy. Conviene **dividirlo en issues hijas** y cerrar cada una por separado.

### 44-A · Modo enlace: el filtro de Tipo no debe ofrecer tipos incompatibles (S/M)

**Evidencia.** `TransactionsPage.build` ya filtra las filas con `linkMode.accepts(...)`
(`transactions_page.dart:226-232`), y Deudas pasa `requiredType` (gasto/ingreso según la
dirección). Pero la barra de filtros (`TransactionsFilterBar`, línea 574) y la sección «Tipo»
de `UnifiedFiltersSheet` (línea 529) no conocen el modo enlace: el usuario puede cambiar a
Ingreso, ver la lista vacía y no entender por qué. `openUnifiedFiltersSheet` no recibe
`linkMode`.

**Plan.**

1. Llevar el `linkMode` (o una política mínima de filtros) hasta `TransactionsSearchRow` /
   `openUnifiedFiltersSheet` / `UnifiedFiltersSheet`.
2. Con `requiredType != null`, **ocultar** la sección Tipo (o mostrarla bloqueada con el copy
   «Solo gastos/ingresos»; recomiendo ocultar porque el filtro ya es invisible) y fijar
   `filter.types` al tipo permitido al entrar, sin que un filtro residual de la pantalla
   normal deje la lista vacía.
3. Mantener el resto de filtros (cuenta, fecha, presupuesto, categoría, etiqueta) intactos y
   no persistir el tipo forzado al salir.
4. Tests en `transactions_page_link_mode_test.dart`: ambas direcciones; abrir filtros no
   muestra Tipo; aplicar filtros no rompe el tipo bloqueado; los tipos de fila siguen
   restringidos.
5. Gate de UI: no es pantalla nueva; ajustar `design-system/billetudo/pages/transacciones.md`
   con el estado de filtros en modo enlace y revisar con Pencil si cambia el sheet.

### 44-B · Rediseño/condensación de Movimientos, saldos por cuenta y evaluar drawer (L)

> 2026-12-24: propuestas A/B/C en `docs/fixes/movimientos-redesign-proposals.md`; saldos inline ya implementados (`51663eed`).

**Evidencia.** El commit `8bf63186` ya quitó el carrusel de saldo e introdujo el chrome
scroll-aware, pero la pantalla sigue apilando: header, buscador, chips de cuenta, Period
Stepper, filtros, banner de enlace, capturas pendientes, totales y lista. El saldo por cuenta
que se retiró no volvió a aparecer y la pregunta de fondo (drawer u otro estilo) es una
decisión de diseño, no un bug.

**Plan.**

1. **Diseño primero en Pencil** (tema claro): 2-3 propuestas para Movimientos que resuelvan
   jerarquía y recuperen el saldo por cuenta sin ocupar una fila fija más. Ideas a evaluar:
   saldo dentro del chip de cuenta o en un resumen contraíble; agrupar buscador/filtros/orden
   en un único control; alternativa de navegación con drawer (comparar alcanzabilidad con la
   barra inferior y el FAB).
2. Criterios de evaluación: no perder ningún filtro; saldos por cuenta visibles sin una nueva
   fila permanente; targets de 44; a11y; link mode y capturas pendientes siguen cabiendo;
   scroll-aware se mantiene.
3. Usuario elige; documentar en `design-system/billetudo/pages/transacciones.md` con nodeIds
   claro/oscuro; recién entonces implementar y actualizar goldens, pruebas de widget y Patrol.
4. No implementar a ciegas: el gate de Pencil es obligatorio para cualquier pantalla.

Tamaño L, con aprobación y diseño bloqueando código. Es la única parte de #44 que es mejora
de UX y no un defecto puntual: sacarla a issue aparte.

### 44-C · Presupuesto ya excedido: mostrar cuánto ascendería con los pagos programados (M)

**Evidencia.**

- `BudgetProgress.isScheduledOverspendRisk` exige `!isOverspent`
  (`budget_progress.dart:74-82`), así que un presupuesto ya excedido nunca entra en estado de
  riesgo.
- `HomeHeroStateResolver` devuelve `overspent` antes de evaluar el riesgo
  (`hero_state.dart:67-72`).
- `FeaturedBudgetHero` solo pinta el `RiskNote` si `_isRisk`
  (`home_hero_card.dart:144, 283-290`). La barra sí dibuja el tramo programado, pero el texto
  con la cifra no aparece.

**Plan.**

1. En el dominio, separar la proyección del estado: getters neutros
   `scheduledTotalMinor = spentMinor + scheduledMinor`,
   `scheduledOverageMinorIfApproved = max(0, total - amountMinor)` y
   `hasScheduledProjection = scheduledMinor > 0`. **No** tocar
   `isScheduledOverspendRisk`/`scheduledOverageMinor` para no alterar el estado de riesgo ni
   el insight de IA.
2. En el hero, cuando `heroState == overspent` y hay `scheduledMinor > 0`, añadir debajo una
   línea de proyección (reusar `RiskNote`/tokens de alerta) con el total resultante y el
   exceso proyectado, manteniendo «Excedido por $Z» como cifra principal. Copy nueva es+en.
3. Pasada de diseño en Pencil: extender el hero excedido con la línea de proyección
   (claro/oscuro) antes de implementar.
4. Tests: `budget_progress` (excedido + programado > 0), `hero_state` (precedencia sigue
   siendo overspent), `home_hero_card_test`, 2 goldens nuevos
   `home_page_hero_overspent_with_scheduled_{light,dark}`.
5. Aceptación: si ya está excedido y hay pagos programados pendientes, el hero dice a cuánto
   ascendería sin ocultar el exceso actual; con `scheduledMinor == 0` no cambia nada.

### 44-D · Capturas pendientes duplicadas en Avisos (M)

**Evidencia.** El requisito HU-07 (`docs/requirements/fase-2/19-notificaciones-bancarias.md`)
dice que dos capturas del mismo emisor, mismo monto y a pocos minutos **se presentan
agrupadas, no como dos filas independientes**. Hoy:

- `FindDuplicateCandidates` ya las detecta como `CaptureDuplicateCandidate` con
  `sameIssuer: true` y confianza `high` (`find_duplicate_candidates.dart`).
- Pero `NoticesCubit._resolveDuplicate` solo acepta grupos con `sameIssuer: false`
  (`notices_cubit.dart:232-240`); ese caso se ignora y se pinta una card por captura.
- Además la ingesta no es idempotente: `PendingCaptureRepositoryImpl.ingestParsedCaptures`
  inserta todo lo que llega, y el listener Android hace `buffer.add` en **cada**
  `onNotificationPosted` (`BilletudoNotificationListenerService.kt`), cuando una misma
  notificación puede publicarse varias veces.

**Plan.**

1. Confirmar en dispositivo si el «duplicado» es la misma notificación re-postada (mismos
   `sourcePackage` + `postedAt` + monto + moneda + dirección) o dos avisos distintos del
   mismo emisor (autorización + liquidación). No loguear texto de notificación.
2. **Idempotencia exacta en la ingesta**: descartar repeticiones de la misma huella derivada
   (package, regla, postedAt, monto, moneda, dirección, comercio/last4). Puede resolverse en
   `PendingCaptureBuffer.add`/servicio (el `postTime` de Android es estable para una misma
   notificación) y/o con una comprobación atómica al ingerir. Evaluar si alcanza sin tocar
   esquema; si se crea una clave única, implicaría `schemaVersion` + paridad PowerSync.
3. **Agrupación visual same-issuer**: extender `CaptureGroupView`/`_recompute` para plegar
   también el caso `sameIssuer && high` en una card con contador («2 avisos del mismo
   movimiento») y forma de revisar las dos filas. Nunca borrar ni fusionar automáticamente
   datos del usuario (regla HU-07).
4. Tests: candidatos same-issuer, agrupación en `notices_cubit_test`, idempotencia de ingesta
   (misma huella no inserta dos filas; huella distinta sí), golden de la card agrupada.
5. Aceptación: aviso repetido = una card agrupada con las filas disponibles; el par
   wallet+banco actual no cambia; ninguna captura real se pierde.

### 44-E · Meta: mostrar la fecha objetivo elegida (S/M)

**Evidencia.** `Goal.targetDate` existe, se edita en el form y ordena la lista, pero **ninguna
pantalla lo muestra**: buscando `targetDate` en `lib/features/goals/presentation/` solo
aparece el formulario. El detalle dice «Necesitas aportar $X al mes para llegar a tu fecha»
sin decir cuál (`goal_detail_fixed_zone.dart:181-207`), y la card de lista solo muestra
`{pct}% completado` (`goal_card.dart:108`). La captura del 2026-12-09 confirma el detalle sin
ninguna fecha.

**Plan.**

1. Mostrar la fecha elegida como dato propio (no escondida dentro del texto de proyección),
   para que se vea también en los estados sin historial/vencida: p. ej. una línea «Fecha
   objetivo · 15 dic 2026» en la zona fija del detalle, y el estado sin fecha ya cubierto por
   `goalProjectionNoTargetDate`.
2. Evaluar con diseño añadirla también en `GoalCard` (junto al %), para escanear la lista;
   es decisión de producto. Pasar por Pencil y actualizar `metas.md` (frames con/sin fecha,
   claro/oscuro).
3. Revisar los textos de proyección: o bien integran la fecha explícita, o se mantiene el
   copy actual más la línea de fecha.
4. Tests: widget del detalle para `targetDate` con/sin fecha y vencida; goldens claro/oscuro;
   l10n es+en; formato de fecha por locale (`GoalFormat.dateLong`).
5. Aceptación: al abrir una meta con fecha objetivo se lee la fecha sin entrar a editar.

### 44-F · Confirmar/colapsar el monto debe evaluar la operación pendiente (S/M, dinero)

**Evidencia.** Con `1.000.000 + 300.000` sin pulsar «=», guardar guarda `300.000`. En ambos
calculadores el operador pendiente vive fuera del `amountMinor` confirmado:

- Transacciones: `amountEqualsPressed` evalúa (`transaction_form_cubit.dart:513-535`) pero
  `fieldBlurred` solo cierra el foco (línea 657) y `_buildDraft` usa `state.amountMinor`
  (línea 742). `TransactionAmountFixedZone` pasa `onConfirm: onCollapse` (línea 298).
- Pagos programados: `ScheduledPaymentEditableAmountField._collapse` solo cambia
  `_expanded` (línea 125) y `onConfirm: onCollapse` (línea 274). El buffer es local al widget
  y el header llama directo a `cubit.submit()`; el sheet de confirmación tiene además su
  propio botón Confirmar (`confirmEnabled: false` en el keypad).

**Plan.**

1. Definir una operación final «liquidar cálculo pendiente»: si hay operador+operando,
   evaluar con la misma aritmética de enteros de `_evaluate`, limpiar el cálculo y dejar
   `justEvaluated` igual que «=». Sin operador pendiente, no-op.
2. Dispararla en **todos** los caminos que leen/cierran el monto: «=», check del teclado,
   chevron de colapsar, pérdida de foco y **el check del header / Guardar**; también el
   Confirmar del sheet. No depender de que el usuario toque «=».
3. En Pagos programados el buffer está en el widget y el submit en el cubit: llevar el estado
   del cálculo al cubit/estado (fuente única) o exponer una forma explícita de liquidarlo antes
   de que el padre lea el monto. Evitar un `GlobalKey` como unica coordinación.
4. Tests: `CalculatorAmountBuffer` + `TransactionFormCubit` (secuencia 1.000.000 + 300.000;
   colapsar; check; guardar; cadena de operaciones; división por cero) y widgets de ambos
   formularios más el sheet de confirmación. Tests de que «=» conserva su comportamiento.
5. Aceptación: cualquier camino que confirme o colapse deja el resultado de la operación; si
   no hay operación pendiente, el comportamiento actual no cambia.

## Orden sugerido

1. **#44-F** (dinero incorrecto) y **#17** (fallo silencioso que bloquea guardar): fixes S/M
   sin diseño nuevo más allá de no ocultar el error.
2. **#44-C** (el hero informa mal) y **#44-E** (fecha objetivo): S/M con una pasada de Pencil
   y goldens.
3. **#44-A** y **#44-D**: defectos de UI/datos, M.
4. **#44-B**: exploración de diseño L; puede correr en paralelo, pero no se implementa hasta
   que el usuario elija propuesta.

## Cómo se verificó este triage

- Revisión de los 10 issues abiertos y todos sus comentarios (`gh issue view`).
- Búsqueda de los commits que los referencian (`git log --grep`, `gh api .../timeline`) y
  lectura de los cambios reales en el árbol de `dev`, no solo de los mensajes de commit.
- Para #17 se ejecutó además un `ScheduledPaymentDraft.validated()` mínimo (frecuencia
  `once`, `nextDate` 2026-12-24, `endDate` 2026-12-22): devuelve
  `ValidationFailure(the end date cannot be before the next date)`.
- Para el resto de los puntos abiertos se verificó la ruta de código que produce el reporte.
- Se corrieron suites focalizadas de las áreas de los issues cerrados
  (`transaction_repository_impl_test`, `watch_home_ai_insight_test`, `home_cubit_test`,
  `login_page_test`, `transactions_page_scroll_fab_test`,
  `scheduled_payment_form_cubit_test`, `get_scheduled_payments_test`,
  `account_sheet_test`): **142 tests, todos verdes**.
- **Hallazgo colateral (no corregido acá):** al correr
  `scheduled_payment_repository_impl_test.dart` con el reloj real del 2026-12-24 hay
  86 verdes y **1 fallo sensible a la fecha**: el caso «cursor futuro no materializa nada»
  usa `nextDate = 2026-12-01`, que ya quedó en el pasado; el repositorio usa `clock.now()` y
  materializa la ocurrencia. No invalida los arreglos de #16/#20, que tienen sus propios
  tests en verde; es un test que hay que hacer determinista (inyectar clock) en un fix
  aparte.

## Acciones ejecutadas en GitHub

- Cerrados como `completed` con comentario de evidencia: **#8, #16, #19, #20, #25, #26, #34**.
- Cerrado como `not planned` con explicación: **#35** (node IDs obsoletos de #34; decisión de
  no tocar «Más» ya registrada en `inicio.md`).
- **#17** y **#44** quedan abiertos con un comentario de triage que resume el estado y apunta
  a este plan.
