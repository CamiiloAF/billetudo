# Enlazar un movimiento ya registrado como registro inicial de una deuda nueva (link-existing-movement-to-new-debt)

## Objetivo y criterios de aceptación

Al **crear** una deuda, el usuario puede elegir un **movimiento ya registrado** (`Transaction`) y
usarlo como su **registro inicial**, en vez de crear un movimiento nuevo. El monto de apertura se
**deriva del movimiento** (no se teclea dos veces) y la creación es **atómica**: la deuda guarda
`principalMinor = 0` e `initialTransactionId` = ese movimiento, y el movimiento gana sólo su
`debtId` (+ `updatedAt`); no se inserta ninguna `Transaction`, no se mueve ninguna cuenta y el
saldo derivado cuenta el monto una sola vez. Sin cambios de esquema (`schemaVersion` sigue 35).

Tamaño: **M** · Review: finance + ui-conventions (0 CRÍTICO) · QA: suite completa verde · e2e: skip justificado.

1. En el **form Crear deuda** (no en edición) aparece la fila "¿Ya lo registraste? Enlaza un
   movimiento" debajo del monto héroe.
2. La fila abre **Movimientos en modo enlazar** (pantalla existente reusada, no una copia):
   banner propio, sin FAB, back = cancelar. Filtra por tipo desembolso según la dirección, misma
   moneda, fecha ≥ día de inicio, sin `debtId`/`goalId` y sin transferencias. Sin cuentas activas
   se muestra el puente `AccountGateSurface.linkMovement`.
3. Al elegir, el form vuelve con: **héroe en solo lectura** mostrando el monto del movimiento
   (sin teclado, sin foco, sin caret, pill de moneda sin chevron) y una **banda** con la
   identidad del movimiento (**nota → categoría → "Movimiento"**), fecha con año (+ categoría si
   el título es la nota), y las acciones **"Cambiar"** y **"×"** (quitar enlace).
4. "×" quita el enlace y **restaura el monto tecleado** anterior; "Cambiar" reabre el picker.
5. Con enlace, "Crear deuda" crea la deuda **sin abrir el sheet `EXQfv`** y sin movimiento nuevo.
6. Sin enlace, el flujo previo queda intacto: sheet con "No, solo la deuda" / "Sí, elegir cuenta",
   cuenta, item 2b.
7. Cambiar **dirección** o **moneda** con enlace vigente lo desengancha; cambiar la **fecha de
   inicio** sólo lo desengancha si el nuevo día queda **después** del día del movimiento.
8. Cualquier fallo al crear enlazando (movimiento borrado/enlazado/cambiado entre el picker y el
   submit) queda en `ready` + `failedField = transactionId` y muestra `debtOpeningLinkError`, sin
   persistir nada.
9. La escritura revalida la elegibilidad **dentro** de la transacción Drift (guard SQL). Si el
   guard no matchea → rollback (no queda deuda) y `ValidationFailure` accionable, nunca
   `DatabaseFailure`. Cobertura: moneda exacta (paridad dominio↔guard), día calendario.
10. l10n es+en en el mismo cambio, con placeholders y descripciones; cero strings hardcodeados.
11. Regresión: `flutter analyze` limpio y suite completa verde; goldens de editar deuda
    byte-idénticos.

## Qué cambió

| Archivo | Qué |
|---|---|
| `lib/features/debts/domain/entities/debt_opening_movement_candidate.dart` | DTO de dominio mínimo del movimiento evaluable (id, monto, moneda, tipo, fecha, `debtId`, `goalId`). |
| `lib/features/debts/domain/services/debt_opening_link_rules.dart` | Reglas puras de elegibilidad (desembolso por dirección, moneda exacta, fecha por día, sin enlace previo, no transferencia, monto > 0) con `ValidationFailure(field: transactionId)`. |
| `lib/features/debts/domain/usecases/create_debt_with_linked_movement.dart` | Caso de uso: valida draft (y `id == null`), lee el candidato, aplica reglas y delega la escritura. |
| `lib/features/debts/domain/repositories/debt_repository.dart` | `getOpeningMovementCandidate` + `createDebtWithLinkedMovement` con contrato documentado (principal 0, `initialTransactionId`, sin movimiento nuevo). |
| `lib/features/debts/data/datasources/debts_local_datasource.dart` | `DebtOpeningLinkConflict` + `createDebtWithLinkedMovement` atómico: inserta deuda y sella el movimiento con guard SQL completo; `throw` para rollback. |
| `lib/features/debts/data/repositories/debt_repository_impl.dart` | Implementa ambos métodos: fuerza `principalMinor = 0`, mapea conflicto a `ValidationFailure`. |
| `lib/features/debts/presentation/cubit/debt_form_cubit.dart` | Inyecta el caso de uso; `openingLinkDraft`, `attachOpeningMovement`, `clearOpeningMovement`, `submit()` sin sheet con enlace, desenganche por coherencia, failure → `failedField`. |
| `lib/features/debts/presentation/cubit/debt_form_state.dart` | Resumen del movimiento enlazado + monto previo tecleado + `linkedOpeningMovementTitle` (nota → categoría → null). |
| `lib/features/debts/presentation/cubit/debt_opening_link_draft.dart` / `debt_opening_link_selection.dart` | VOs de navegación y de retorno del picker. |
| `lib/features/debts/presentation/pages/debt_opening_link_mode_page.dart` | Selector puro sobre `TransactionsPage` + `TransactionsLinkMode` (banner propio, filtros, un solo pop, tutorial). |
| `lib/features/debts/presentation/pages/debt_form_page.dart` | Fila E1, hero read-only, banda, navegación al picker, snackbar de error. |
| `lib/features/debts/presentation/widgets/debt_amount_hero_field.dart` | Modo `readOnly` (sin foco/caret/`onChanged`, re-siembra el monto) sin cambiar los usos editables. |
| `lib/features/debts/presentation/widgets/debt_opening_linked_movement_band.dart` | Banda del movimiento enlazado (título, subtítulo, Cambiar, ×). |
| `lib/features/debts/presentation/widgets/debt_link_existing_button.dart` | `DebtLinkExistingButton` extraído de `debt_payment_sheet.dart` (reusado por abono y por el form); defaults intactos salvo `minimumHeight` 40→44 (MASTER). |
| `lib/features/transactions/presentation/widgets/transactions_link_mode.dart` | `requiredCurrency` + `emptyMessage` opcionales (aditivos; `null` conserva el comportamiento de Deudas/Metas). |
| `lib/features/transactions/presentation/pages/transactions_page.dart` | Usa `emptyMessage` del link mode con el copy actual como fallback. |
| `lib/core/router/app_router.dart` | Ruta `/deudas/enlazar-registro` (declarada antes de `/deudas/:id`) con `AccountGatedRoute(linkMovement)` y redirect si falta el draft. |
| `lib/core/l10n/arb/app_es.arb` + `app_en.arb` (+ gen) | Claves nuevas del flujo; se borró la clave muerta `debtOpeningLinkedTo`. |
| `lib/core/di/injection.config.dart` | Regenerado (`build_runner --force-jit`). |
| `docs/requirements/fase-1/08-deudas.md` (HU-01) | Requisito de la nueva vía, elegibilidad y atomicidad. |
| `design-system/billetudo/pages/deudas.md` | Frames nuevos de estado, anatomía de la fila/banda, node IDs claro/oscuro y reglas de coherencia. |
| `billetudo.pen` | Fila E1 en los 4 forms canónicos + 4 estados "registro enlazado" (claro/oscuro × ambas direcciones). |

## Diseño (Pencil)

Frames nuevos/actualizados (aprobados por el usuario, claro y oscuro):

| Pieza | Claro | Oscuro |
|---|---|---|
| Fila "Enlazar un movimiento" dentro del form Yo debo | `dUryC` → row `WxnaW` | `qEkJE` → row `uGLg7` |
| Fila dentro del form Me deben | `B36jV` → row `N0aEtt` | `pn5Qx` → row `JP0J3` |
| Estado registro enlazado Yo debo | `T0kMm` (banda `J3kpGS`) | `KCPdV` (banda `OyuWf`) |
| Estado registro enlazado Me deben | `CVEAx` (banda `KdJ4H`) | `bkXjU` (banda `dgEQY`) |

Notas de diseño: la fila usa `$primary-on-soft-strong` (sobre `$background`, `$primary-on-soft`
falla AA 4.41:1); la banda es `$primary-soft` con título/acciones `$primary-on-soft-strong` y
subtítulo `$text-secondary`; "×" (`W1sV7n` / `gZRGW`, 44×44) no estaba en la primera pasada y se
aprobó después. El "Cambiar" pasó a 44×44 efectivo (con padding vertical 12 la banda mide 68).
El banner del picker es copy nuevo sobre la geometría existente de `g0x859` (sin frame propio).

## Verificación

- `dart analyze` (repo completo, incluye `integration_test/`): **No issues found!**
- `flutter test` (suite completa, árbol final): **+6232 passed, 1 skip preexistente, 0 fail** (6:40).
- Tests nuevos: 3 suites de domain/data (26), cubit/picker/flujo del form, banda, hero read-only,
  ruta+gate, link mode (`requiredCurrency`, `emptyMessage`), goldens (4 nuevos estados "enlazado"
  + 10 de crear regenerados por la fila; editar byte-idéntico).
- QA: los 13 criterios cubiertos (unit > widget), sin gaps automatizables.
- e2e **skip justificado**: no hay device booteado; el AVD vive en un volumen fuera de los
  writable roots del sandbox y el snapshot timeoutea. No es falta de `.env.dev`. Requiere corrida
  Patrol en device real después.

## Reviews y fixes aplicados

- **finance-code-reviewer**: cero CRÍTICO. Verificado dinero en enteros, atomicidad/rollback,
  `updatedAt`, `principalMinor = 0` también en update, capas limpias, sin cambio de esquema.
  Se aplicaron: paridad exacta de moneda dominio↔guard, fallo no-validation → snackbar,
  campo `currency` muerto fuera del VO, desenganche por fecha sólo si queda después.
- **ui-convention-reviewer**: las 3 reglas duras sin hallazgos; tokens/contrastes/tap targets OK.
  Se aplicaron: variante de banner sin nombre de deuda, clave l10n muerta, subtítulo con año y
  separador localizable, `minHeight`+radio token en la banda, empty state del picker,
  `minimumHeight` 44 del botón compartido, descripción de l10n.

## Gaps conocidos / follow-ups (no bloquean esta feature)

1. **Borrar el movimiento de apertura deja la deuda en $0** (pre-existente también para deudas
   item-2): `deleteTransaction` no consulta `Debts.initialTransactionId`. Follow-up de producto:
   bloquear el borrado con mensaje accionable o "desregistrar" la deuda copiando el monto a
   `principalMinor` y limpiando `initialTransactionId`, atómico.
2. **Cambiar la dirección en edición re-sincroniza en silencio el tipo del movimiento real** (regla
   2b, aprobada explícitamente para aperturas enlazadas): afecta el saldo de la cuenta. Aceptado.
3. **El picker hereda los filtros vigentes de Movimientos** (cuenta/período): un registro inicial
   antiguo puede requerir navegar período. Patrón preexistente del link mode.
4. **Gate de cuentas**: enlazar exige ≥1 cuenta activa aunque no mueve dinero (decisión de
   producto heredada; el puente ofrece crear una).
5. **`linkTransaction` (HU-02) no exige `debtId IS NULL`** (defensa en profundidad sugerida): la
   UI lo evita; no se aplicó para no tocar el flujo del abono en esta corrida.
6. **Héroe compartido**: el `$` se dibuja pegado al padding y las cifras centradas (defecto
   preexistente, visible también en el abono y en el estado read-only). Fuera de alcance.
7. **`.pen` pendiente de guardar**: el tool MCP `save` de esta versión falla
   ("failed to save the document"); el usuario debe hacer **Cmd+S** en Pencil.
8. **Higiene de canvas (preexistente, no de esta feature)**: sobran `q595B`/`SuCCT` (frames TMP
   de prueba) y `q5T1Kc` (duplicado oscuro viejo del form).

## Checklist manual (humano)

- Teclado real: con el héroe enfocado, tocar "Enlaza un movimiento" oculta el teclado; al volver,
  tocar el héroe enlazado no abre teclado.
- Gestos del picker en device: scroll, back gesture iOS, doble tap (un solo pop), filtros.
- Tema oscuro en device (banda, héroe read-only, fila) con luz ambiente.
- Escala de texto 130–200%: banda con ellipsis sin romper; "Cambiar" y "×" tocables.
- Lector de pantalla: la banda anuncia el movimiento y "×" expone "Quitar enlace"; el héroe
  enlazado no se anuncia como editable.
- Monto con centavos y montos largos sin overflow.
- Correr Patrol en device (escenario "crear deuda enlazando un movimiento ya registrado").

## Estado

Código **sin commitear** (working tree sucio a propósito; el humano commitea). El `.pen` requiere
un **Cmd+S** final en Pencil para persistir los frames de esta corrida.
