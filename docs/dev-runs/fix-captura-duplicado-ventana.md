# Fix: el "posible duplicado" comparaba movimientos a 41 horas de distancia (fix-captura-duplicado-ventana)

## Reporte del usuario (2026-11-12)

> "Revisa y soluciona esto: No tiene sentido que piense que es un movimiento duplicado 2468 minutos después."

Captura del Centro de avisos (Android, tema oscuro): un aviso de Nu por $20.000, "Hoy, 6:29 a. m.",
marcado **Posible duplicado** contra un gasto ya registrado de $20.000 (categoría "Otros gastos",
cuenta "Ahorros Bancolombia") de dos días antes. La tira de comparación imprimía literalmente
"Mismo monto · 2468 minutos antes".

## Causa raíz

Dos defectos, uno de lógica y uno de copy:

1. **La ventana era de ±48 horas.** `FindDuplicateCandidates` trataba como candidata cualquier
   transacción con el mismo `amountMinor`, `currency` y dirección dentro de
   `transactionWindow = Duration(hours: 48)` — sin ninguna condición de cercanía real. Con montos
   redondos y frecuentes ($20.000) eso produce al menos un falso positivo por día: 2468 minutos
   = 41 h, dos compras distintas del mismo monto, no una vista dos veces.
2. **El veredicto imprimía minutos crudos a cualquier escala.** `captureDuplicateVerdict` dividía
   la distancia siempre por minuto, así que el error de la regla se leía como una cifra absurda
   dentro de la tarjeta.

Agravante de diseño que orienta la solución: `Transaction.date` suele guardarse **date-only
(medianoche)**, porque el `DatePickerSheet` propio devuelve `DateUtils.dateOnly`; solo el default
(`clock.now()`) conserva hora. Para una fecha elegida la precisión sub-hora no significa nada: la
unidad humana es el **día calendario**.

## Qué cambió

| Archivo | Qué |
|---|---|
| `lib/features/capture/domain/usecases/find_duplicate_candidates.dart` | Regla nueva de transacciones candidatas: mismo tipo + `_isSameMoment` = **mismo día calendario local** que `capture.postedAt`, o a lo sumo `sameMomentGrace` (2 h) de distancia. `transactionLookupWindow = 26 h` es **solo** la cota de consulta al repositorio (cubre el día local más largo, 25 h con DST, y la gracia). Se documenta el caso real, el tradeoff y se conserva intacto el contrato "la app nunca fusiona ni descarta". |
| `lib/features/capture/presentation/utils/capture_presentation.dart` | `captureDuplicateVerdict` humaniza la distancia: minutos < 1 h, horas < 24 h, días como fallback defensivo (nunca más "2468 minutos"). La dirección "antes/después" y la cláusula de cuenta no cambian. |
| `lib/core/l10n/arb/app_es.arb` + `app_en.arb` (+ `gen/` regenerado) | 4 keys nuevas: `captureDuplicateVerdictHoursBefore/After` y `...DaysBefore/After`, ICU con plural `=1` en es y en. |
| `lib/features/capture/domain/entities/duplicate_candidate.dart` | Comentario de `DuplicateConfidence.possible` alineado a la regla nueva (decía "wide window… a day later"). |
| `test/features/capture/domain/usecases/find_duplicate_candidates_test.dart` | Fixture de transacción a mismo día; 5 tests nuevos de regresión y bordes (19 en total). |
| `test/features/capture/presentation/utils/capture_duplicate_verdict_test.dart` (nuevo) | 12 tests del formato: minutos/horas/días, ambos sentidos, es/en, bordes 59/60 min y 23h/24h, "misma cuenta" presente/ausente, y el par reportado (2468 min) nunca se imprime en minutos. |
| `integration_test/capture_inbox_patrol_test.dart` | Solo comentario: el que describía la ventana ±48 h ahora describe la regla nueva. El seed usa `now`, así que el escenario sigue alcanzando la tarjeta de duplicado sin cambiar awaits ni aserciones. |

## Decisión de producto (cierra el "Pendiente de decidir" de HU-07)

Quedó registrada en `docs/requirements/fase-2/19-notificaciones-bancarias.md` (HU-07):

- La deduplicación contra transacciones ya registradas exige **mismo día calendario local**, con
  **2 h de gracia** para el cruce de medianoche y los avisos demorados.
- Se descartó la ventana amplia de ±48 h: atrapa más duplicados reales a cambio de marcar como
  sospechosos movimientos que no pueden ser el mismo. Cada falso positivo erosiona la confianza en
  la bandeja, y la marca es solo una sugerencia.
- La cuenta **no** es requisito de match: es una sugerencia (HU-03) y una cuenta distinta no es
  evidencia contra el duplicado; solo refuerza la línea de veredicto cuando coincide.
- La distancia se muestra en la unidad que corresponde (minutos, horas, días).
- **Costo aceptado:** el doble registro en el que el usuario le puso a la transacción una fecha de
  otro día calendario ya no se marca. Precisión sobre recall, por decisión de producto.

## Verificación

| Comando | Resultado |
|---|---|
| `flutter analyze` (árbol completo) | **No issues found!** |
| `flutter test test/features/capture` | **668 passed, 0 failed** (incluye widget + todos los goldens de captura) |
| Goldens `duplicate_compare_card` | 4/4 byte-idénticos: el fixture compara 51 minutos ("51 minutos antes"); no se regeneró ningún PNG |
| `dart format --set-exit-if-changed` sobre los archivos tocados | limpio |
| Revisión independiente (`finance-code-reviewer`) | APROBADO CON OBSERVACIONES; la observación de fondo (comentario obsoleto en `duplicate_candidate.dart`) quedó aplicada |
| `flutter gen-l10n` | regenerado; el diff de `lib/core/l10n/gen/` es solo de adiciones |

## Pendientes / riesgos

- **Sin device en este sandbox:** el caso real (aviso de Nu $20.000 de hoy vs gasto de $20.000 de
  hace 41 h → ya no debe aparecer la tarjeta de duplicado) y el copy nuevo en layout real no se
  vieron en pantalla. El golden de la tarjeta solo cubre la distancia de 51 minutos; el ancho de
  "Mismo monto · 23 horas después · misma cuenta" (la línea es `maxLines: 1` + ellipsis) convendría
  mirarlo una vez en dispositivo. El Patrol de captura no se corrió (no hay device/emulador).
- **DST:** `transactionLookupWindow` se subió a 26 h para que la cota de consulta siga siendo
  estricta superset del día calendario local en zonas con horario de verano (día de 25 h; 26 h si el
  cambio es de dos horas). Con 24 h, un par del mismo día podía quedar fuera del `SELECT` una vez al
  año — falso negativo, nunca falso positivo. No hay test unitario posible porque depende de la TZ
  del host; queda acotado y documentado en el código.
- **Falso negativo aceptado:** ver "Decisión de producto".
- `NoticesCubit` cachea el resultado del lookup por captura en memoria; si el usuario registra la
  transacción con Avisos abierto, la marca no se recalcula hasta reabrir la pantalla. Preexistente,
  fuera del alcance de este fix.
