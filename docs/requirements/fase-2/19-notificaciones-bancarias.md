# Feature: Lectura de notificaciones bancarias (Android)

**Nivel:** 0 (gratis, ilimitado, sin anuncios)
**Plataforma:** **Solo Android.** iOS no expone las notificaciones de otras apps a terceros — ver "Alcance por plataforma".
**Feature dir:** `lib/features/capture/` (hoy vacío)
**Tablas Drift:** `Transactions` (existente, `TxSource.notification` ya en el enum), **`PendingCaptures`** (nueva)

## Contexto

Fase 2 ataca el costo de registrar un gasto: **captura sin fricción, 100% en el dispositivo, sin backend y sin costo marginal**. Esta feature es el diferenciador Android-first del producto (`docs/Plan_Monetizacion_y_Tecnico.md` §2 y §8): cuando el banco notifica "Compra por $45.900 en EXITO CALLE 80", la app ya tiene monto, comercio y fecha sin que el usuario escriba nada.

**Es la primera pieza que se construye dentro de Fase 2** (decisión 2026-08-17), por ser la de mayor impacto en el mercado objetivo.

**Es Nivel 0** (ver "Frontera Nivel 0 / Nivel 1" en `../README.md`): el parseo usa **reglas locales**, no LLM. El parseo con LLM llega en Fase 4 como Nivel 1 — una mejora de precisión que se suma encima y que **nunca puede bloquear ni degradar lo entregado acá**. Si el usuario no tiene Premium ni Modo anuncios, la captura por notificación sigue funcionando igual de bien que el día del lanzamiento.

**Modelo de confirmación** (decisión 2026-08-17, aplica a toda Fase 2): voz y OCR pre-llenan el formulario de transacción existente porque el usuario está presente y mirando. Las **notificaciones bancarias no**: llegan cuando el usuario no está en la app, muchas veces mientras hace otra cosa. Por eso caen en una **bandeja de capturas pendientes** y **nada se registra sin confirmación humana**. Una app de finanzas que inventa movimientos sola destruye la confianza en el saldo, que es el dato del que depende todo lo demás.

## Alcance por plataforma

- **Android:** vía `NotificationListenerService` (permiso `BIND_NOTIFICATION_LISTENER_SERVICE`). Es la única vía soportada.
- **iOS:** **no existe y no va a existir.** iOS no permite a una app de terceros leer las notificaciones de otras apps. En iOS la app **no debe** mostrar esta feature, ni siquiera deshabilitada con un candado — sería prometer algo imposible. En su lugar, la superficie de captura en iOS es **voz** (`17-captura-voz.md`) y **OCR de recibo** (`18-captura-ocr.md`), que sí son multiplataforma.
- Cualquier texto de marketing o de ayuda que mencione esta feature debe decir "en Android" explícitamente.

## Historias de usuario

### HU-01 — Activar la lectura de notificaciones (permiso especial)
Como usuario de Android quiero autorizar a la app a leer las notificaciones de mis bancos, para que mis compras aparezcan solas sin tener que escribirlas.

**El permiso no es un diálogo normal.** `BIND_NOTIFICATION_LISTENER_SERVICE` no se pide con `requestPermissions()`: se concede en **Ajustes del sistema → Acceso a notificaciones**, en una pantalla que la app solo puede abrir (`ACTION_NOTIFICATION_LISTENER_SETTINGS`), no controlar. El usuario sale de la app, busca la app en una lista, activa un switch y confirma un diálogo de advertencia del sistema que dice, con esas palabras, que la app podrá leer **todas** las notificaciones.

**Criterios de aceptación:**
- **Explicación antes de salir de la app (obligatoria).** Antes de abrir Ajustes se muestra una pantalla/hoja propia que dice, en lenguaje llano: qué se lee (solo las notificaciones de las apps de banco que el usuario elija), qué se guarda (**solo lo que la app entendió**: monto, comercio y fecha — nunca el texto de la notificación), qué se sincroniza a la nube (esos mismos datos, como cualquier movimiento) y que **ningún movimiento se registra sin que el usuario lo confirme**. Sin esta pantalla, el usuario ve primero la advertencia agresiva del sistema y abandona.
- La misma pantalla anticipa el diálogo del sistema ("Android te va a advertir que la app podrá ver todas tus notificaciones; es la única forma en que el sistema concede este permiso") — que la advertencia no sorprenda.
- Un botón lleva a Ajustes; un botón secundario permite **seguir sin activarlo**, nunca un flujo de una sola salida. El resto de la app funciona íntegra sin este permiso.
- Al volver de Ajustes la app **re-verifica el estado real** del permiso (no asume que el usuario lo concedió por haber ido). Si sigue sin concederse, se muestra el estado "desactivado" sin regaño ni insistencia, con la opción de reintentar.
- Concedido el permiso, el siguiente paso del flujo es elegir de qué apps se escucha (HU-02). Activar el permiso sin seleccionar emisores **no** captura nada.
- El estado del permiso es visible y reversible desde Ajustes de la app en todo momento (ver HU-09).

**Decisión (2026-08-27, revisada el mismo día tras ver el diseño):** se ofrece de forma **contextual, después de que el usuario registra su primer gasto a mano** — no en el onboarding.

- **Por qué salió del onboarding:** la pantalla de explicación es la más densa de la feature (qué se lee, qué se guarda, qué sincroniza, qué va a decir el diálogo del sistema). Metida en el onboarding es demasiada carga para alguien que acaba de instalar la app, y rompe el tono del resto del flujo inicial. Además, pedir el permiso más invasivo del teléfono antes de que el usuario le tenga confianza a la app es la peor conversión posible.
- **Por qué contextual:** justo después de teclear un gasto a mano, el usuario acaba de sentir la fricción que esta feature resuelve. El consentimiento ahí es informado, no un trámite más del arranque.
- La entrada permanente en **Ajustes** sigue siendo obligatoria (HU-09) y es el camino para quien rechace el ofrecimiento contextual o quiera activarlo después.

**Regla de copy — no prometer cobertura que la app no puede garantizar (obligatoria):** el ofrecimiento contextual **no puede** redactarse como "¿quieres que esto aparezca solo?" ni equivalentes. La app no captura todo y nunca podrá: no hay notificación para un pago en efectivo, hay bancos fuera del catálogo, y el sistema puede matar el servicio (HU-09 lo asume explícitamente). Un copy que promete automatización total se rompe con el primer gasto que no aparece, y el usuario concluye que la feature está dañada.
- El copy debe enunciar la **condición**: *"Cuando tu banco te avise de una compra, te la dejo lista para confirmar"*. Dice qué pasa y bajo qué condición, sin prometer el resto.
- Es coherente con el título ya elegido para el explicador, "Leer los avisos de tu banco" — descriptivo, no promesa — y con la mitigación de política de Google Play de más abajo, que prohíbe construir la propuesta de valor sobre "tus gastos se registran solos".

### HU-02 — Elegir de qué apps se escucha (catálogo de emisores)
Como usuario quiero decidir explícitamente cuáles de mis apps bancarias se leen, para que la app no meta las narices en mis chats ni en mis correos.

**Criterios de aceptación:**
- La app muestra una lista de **apps candidatas instaladas en el dispositivo** que coinciden con su catálogo de emisores conocidos (bancos, billeteras y fintechs del mercado objetivo). Cada una tiene un switch, **apagado por defecto**.
- **Nada se procesa de una app que no esté encendida en esta lista.** El filtro se aplica por `packageName` **antes** de leer el contenido de la notificación, no después.
- El usuario puede apagar un emisor en cualquier momento; a partir de ese instante deja de generar capturas (las pendientes ya creadas siguen en la bandeja hasta que las despache, HU-05).
- La pantalla indica cuántos emisores están activos y permite apagarlos todos de un toque, sin tener que revocar el permiso del sistema.

**Decisión (2026-08-27):** catálogo **cerrado**, sin vía de solicitud en esta fase — solo apps del catálogo curado. Es la postura más defendible ante Google Play y ante el usuario ("solo miramos bancos"); el banco pequeño que quede fuera se atiende en una futura ampliación de catálogo, no con un formulario en el lanzamiento.

**Decisión (2026-08-27):** reglas **empaquetadas en la app** (asset local) — coherente con "sin backend, costo $0" y con que la feature siga 100% local desde el día uno. Corregir o añadir un banco exige una release y esperar a que el usuario actualice; se acepta ese costo a cambio de no introducir una dependencia de red en el camino de captura.

**Catálogo de emisores del lanzamiento (decisión 2026-08-27, revisada 2026-09-10):** Nu (Nubank), Nequi y **Google Wallet / Google Pay** — este último usa el mismo mecanismo sin costo adicional de implementación y captura pagos NFC que la app del banco a veces no notifica por separado, y es además el emisor de menor riesgo de política (es una app de Google, no un banco de terceros). Es el catálogo que HU-03 implementa hoy en `assets/capture/issuer_rules.json` y que expone la pantalla de activación de emisores.

**Bancolombia, Davivienda, Daviplata y BBVA Colombia quedan pospuestos (decisión 2026-09-10):** siguen siendo la ampliación de mayor penetración en es-CO y el objetivo natural del catálogo, pero de momento no van — no se han recolectado ni validado ejemplos reales de sus formatos de notificación (ver el pendiente de HU-03 más abajo), así que su interruptor no se ofrece en la UI hasta que tengan reglas validadas. Se retiran del catálogo cerrado activo, no se eliminan del plan: al validar el primero de ellos, se reactiva su fila en la pantalla de emisores y se documenta aquí.

**Apple Pay no aplica y no es una alternativa evaluable** (2026-08-27): esta feature es solo Android (ver "Alcance por plataforma") y Apple Pay no existe en Android. En iOS ninguna app de terceros puede leer notificaciones ajenas, así que no hay variante posible de esta idea en esa plataforma — la captura en iOS es voz (`17-captura-voz.md`) y OCR (`18-captura-ocr.md`). **Pendiente antes de escribir las reglas de parseo:** confirmar el `packageName` real de cada app en Google Play y capturar ejemplos reales (o representativos) del texto de sus notificaciones de compra/pago por emisor, porque el formato varía entre bancos y entre tipos de movimiento (compra con tarjeta, transferencia recibida, pago de servicio) — sin eso no se puede escribir ni probar el regex de HU-03. No copiar reglas de otra app: cada notificación bancaria tiene su propio formato de texto y hay que verificarlo contra la app real, no asumirlo.

### HU-03 — Interpretar una notificación bancaria con reglas locales
Como usuario quiero que la app entienda cuánto gasté, dónde y con qué tarjeta a partir del texto de la notificación, para no tener que teclear nada.

**Criterios de aceptación:**
- El parseo ocurre **en el dispositivo, con reglas/expresiones regulares por emisor**. No hay llamada de red ni LLM en esta fase.

**El parseo corre en Kotlin, dentro del servicio nativo (decisión 2026-08-27).** `NotificationListenerService` recibe notificaciones **con la app cerrada y sin motor Flutter vivo**; combinado con la retención cero (abajo), que exige descartar el texto crudo en el instante en que llega, el parseo debe ocurrir en el proceso nativo. El servicio extrae los campos, descarta el texto y persiste solo lo estructurado.

- **Consecuencia asumida:** HU-03 es la única lógica de negocio del proyecto que **no vive en `domain/` de Dart**, contra la regla general de `CLAUDE.md`. Se acepta a propósito: es la única opción que cumple retención cero de forma limpia y demostrable. Las alternativas se descartaron — un isolate Dart headless tendría que escribir en Drift sobre el `sqlite_async` que administra PowerSync (`drift_sqlite_async` 0.3.1, pre-1.0), territorio no explorado donde un fallo es silencioso; y bufferear el texto crudo para parsearlo al abrir la app **está prohibido** por la retención cero (persistir "hasta que abran la app" es persistir).
- **Mitigación obligatoria — fuente única de reglas + motor espejo:** las reglas viven en un solo `assets/capture/issuer_rules.json`, leído por Kotlin en producción. El **mismo** JSON alimenta una implementación espejo en Dart (`parse_bank_notification.dart`, dominio puro) que existe para poder probar la batería de ejemplos reales con `flutter test` y para el camino de Fase 4. Se duplica el **motor**, nunca las **reglas**: una regla que solo exista en uno de los dos lados es un bug.
- **Vacío de cobertura conocido:** ningún revisor del repo cubre Kotlin. El `IssuerFilter` (filtrado por `packageName` antes de leer `extras`) y el manifest exigen revisión humana explícita.
- Campos que se intentan extraer:
  - **`amountMinor`** (obligatorio): entero en centavos. El formato es-CO usa punto como separador de miles y coma decimal (`$45.900`, `$1.234.567,50`); el parser debe manejar ambos y montos sin decimales. **Si no se puede extraer un monto, no se crea captura** (una captura sin monto no ahorra trabajo, solo genera ruido en la bandeja).
  - **`currency`**: la del emisor/cuenta cuando la notificación no la explicita.
  - **Comercio** (texto libre, ej. `EXITO CALLE 80`): se guarda tal cual se extrajo y se usa como nota sugerida y como llave de aprendizaje (HU-06).

**La nota sugerida se compone de campos extraídos, nunca del texto crudo (decisión 2026-08-27).** La `note` de la transacción se arma **únicamente** con fragmentos que una regla identificó explícitamente como un campo (comercio, pista de tarjeta, tipo de movimiento) — por ejemplo `EXITO CALLE 80` o `EXITO CALLE 80 · tarjeta *1234`. **Está prohibido** usar como nota el contenido literal de la notificación, completo o recortado; en particular, el atajo de "tomar el mensaje y quitarle el monto" es retención cruda disfrazada y no es aceptable. Motivo: la `note` de una `Transaction` **sincroniza a Supabase** como cualquier otro campo, así que volcar ahí el texto de la notificación equivaldría a subir a un servidor el contenido literal de las notificaciones del teléfono — exactamente lo que la retención cero (abajo) y la política de privacidad prometen que no ocurre. La regla que separa lo permitido de lo prohibido: **cada pedazo de la nota debe provenir de un campo que el parser identificó como tal**, no de un fragmento del mensaje que sobró. Cuando se agrupan capturas de billetera y banco (HU-07), la nota puede tomar el mejor comercio de las dos, sujeto a esta misma regla.
  - **Pista de cuenta/tarjeta**: normalmente los últimos 4 dígitos (`*1234`). Se usa para sugerir la cuenta, no para identificarla con certeza.
  - **Fecha/hora**: la de la notificación (`postedAt`) si el texto no trae una explícita.
  - **Tipo de movimiento**: gasto (compra, pago, retiro) vs. ingreso (abono, transferencia recibida, nómina). Ante ambigüedad se asume **gasto** por ser el caso dominante, y el usuario lo corrige al despachar.
- **Se ignoran y no generan captura** las notificaciones que no son un movimiento de dinero: avisos de seguridad, promociones, "tu extracto está listo", recordatorios de pago, códigos OTP. Los OTP además **nunca** se persisten ni se muestran.
- **La categoría no se infiere por reglas de texto** en el lanzamiento: el comercio no dice si "RAPPI" fue mercado o restaurante. Se resuelve al despachar (HU-05) o por aprendizaje (HU-06).
- Cada captura guarda **por qué regla se creó** (id del emisor y de la regla) para poder depurar un parser que empieza a fallar sin tener que guardar el texto crudo.
- Si el emisor está activo pero **ninguna regla hace match**, no se crea captura y no se persiste el contenido. Puede contarse un contador local anónimo de "no parseadas por emisor" (sin texto) para priorizar qué reglas escribir.

**Retención cero del texto crudo (decisión 2026-08-17).** **No se persiste nunca el contenido literal de la notificación** — ni completo, ni truncado, ni de forma efímera. Solo se guardan los campos ya extraídos (monto, comercio, fecha, tipo, pista de cuenta) y el id de la regla que los produjo. El texto crudo existe en memoria durante el parseo y se descarta. Es la **política uniforme de toda la Fase 2**: aplica igual al audio/transcripción de `17-captura-voz.md` y a la imagen/OCR de `18-captura-ocr.md`.

**Consecuencias honestas de esta decisión (asumidas):**
- Cuando el parser entiende mal, el usuario **no tiene el original contra qué contrastar** — solo puede corregir los campos en el formulario al despachar (HU-05). Por eso `sourceRuleId` es obligatorio: es lo único que permite depurar un parser roto.
- En **Fase 4 el LLM solo podrá mejorar capturas nuevas**, procesando la notificación en el momento en que llega. **No podrá re-parsear el histórico**, porque el histórico no existe. Es una capacidad que se renuncia a propósito, no un descuido: recuperarla exigiría guardar el dato más sensible de la app de forma indefinida.
- A cambio, la promesa de privacidad es simple y verificable, y un backup, export o dispositivo comprometido no expone el texto de ninguna notificación.

### HU-04 — Ver la bandeja de capturas pendientes
Como usuario quiero un lugar donde se acumulen las compras que la app detectó pero yo todavía no confirmé, para revisarlas cuando tenga un momento y no perder ninguna.

**Criterios de aceptación:**
- Cada notificación interpretada crea una fila en `PendingCaptures` con `status = pending`. **Nunca crea una `Transaction`.**
- La bandeja lista las pendientes **más recientes primero**, mostrando por cada una: monto, comercio, cuenta sugerida (o "sin cuenta"), fecha/hora y el emisor de origen.
- Cada fila deja claro que **todavía no afecta el saldo** — es una propuesta, no un movimiento. Ni saldos, ni presupuestos, ni gráficas, ni "disponible para gastar" cuentan una captura pendiente.
- Hay un indicador de cuántas pendientes hay, visible sin entrar a la bandeja.
- Estado vacío con tono positivo y neutral ("Todo al día", nunca "no has registrado nada").
- Si el permiso está concedido pero no hay emisores activos, la bandeja explica por qué está vacía y enlaza a HU-02.
- **Decisión (2026-08-27, refinada tras ver el diseño):** además de listarse en la bandeja, cada captura pendiente aparece como **fila "fantasma"** en el listado de transacciones de la cuenta sugerida (`../fase-1/03-transacciones.md`), **fijada al inicio del listado** — no mezclada cronológicamente. Van todas juntas arriba, antes del primer grupo de día. Motivo: intercaladas por fecha se pierden dentro de un historial largo, que es justo lo contrario de lo que la fila fantasma busca (que no se te olvide confirmarlas). La fila lleva una marca visual que la distingue de un movimiento confirmado, y tocarla abre el mismo flujo de despacho de HU-05.
  - Al ir fijadas arriba y no dentro de un grupo de día, **no participan de ningún total diario**, lo que refuerza estructuralmente la regla de que no suman. El encabezado de su bloque debe dejar claro que son propuestas pendientes, no movimientos del día. **Sigue sin ser una `Transaction`** y sigue sin sumar al total del listado, al saldo de la cuenta ni a ningún cálculo — es una fila derivada de `PendingCaptures` que la UI mezcla en el momento de renderizar, no un dato nuevo persistido en `Transactions`. Si la cuenta sugerida no existe o cambia, la fila deja de aparecer en ese listado (sigue en la bandeja).
  - **Motivo de esta decisión:** se evaluó crear la captura ya como `Transaction` real marcada "pendiente" para lograr esta visibilidad sin ir a la campana. Se descartó: el parseo puede fallar (tipo/cuenta por defecto, categoría nunca inferida — HU-03) y una `Transaction` real ya cuenta para saldo/presupuesto/metas/gráficas aunque esté mal; y rompe la deduplicación de HU-07, que hoy resuelve el posible duplicado *antes* de crear cualquier movimiento real — con creación automática habría dos movimientos de dinero simultáneos (el manual y el automático) hasta que el usuario lo note. La fila fantasma da la misma visibilidad sin ese riesgo.

**Decisión (2026-08-27):** la bandeja vive detrás de la **campana del Home**. Ubicación real verificada: el botón está en `lib/features/home/presentation/widgets/home_header.dart:106-113` (`IconButton` con `LucideIcons.bell` y callback `onBellTap`), y el `ComingSoonSheet` que hoy abre vive en `lib/features/home/presentation/pages/home_page.dart:137-144` (`_openBellSheet`, cableado en `:270`). El badge de conteo tiene precedente directo en `home_state.dart:96` (`pendingScheduledCount`) — se sigue ese mismo patrón, no se inventa mecanismo.

**La campana abre una PANTALLA COMPLETA, no una hoja inferior (decisión 2026-08-27, revisada tras ver el diseño).** El primer diseño la resolvió como bottom sheet y quedó claro que no cabe: la campana aloja **dos** contenidos —capturas pendientes por confirmar y avisos/recordatorios (`fase-3/22-centro-notificaciones.md`)— y en una hoja compiten por el mismo espacio limitado, forzando a elegir cuál se sacrifica.
- **Criterio de diseño:** de un solo vistazo, **sin scroll**, el usuario debe poder ver lo que tiene pendiente **más** los avisos. La pantalla completa es lo que hace eso posible.
- Los avisos y recordatorios son, en general, **más importantes** que las capturas por confirmar (un cobro que vence tiene consecuencia; una captura sin despachar no afecta ningún número). La jerarquía de la pantalla debe reflejarlo — pero ambas secciones tienen que caber, que es justo el punto.
- Reemplaza el `ComingSoonSheet` actual por una **ruta propia**, no por otra hoja. El `ComingSoonSheet` de `home_page.dart:137-144` desaparece.
- Sigue aplicando la estructura de **secciones** ya decidida: cada sección se renderiza solo si tiene contenido, y la de avisos queda lista para `22-centro-notificaciones.md` sin rehacer la pantalla. Reusa una superficie que ya existe, encaja con la metáfora de "cosas que requieren tu atención" y es coherente con `fase-3/22-centro-notificaciones.md`, que ya proyecta esa misma campana como bandeja de insights terminales (recordatorios de vencimiento, avisos de presupuesto). Al construir ambas features hay que coordinar el diseño de la campana como contenedor **unificado** de secciones (capturas pendientes, notificaciones del centro), no dos hojas independientes compitiendo por el mismo ícono.

**Pendiente de decidir:** ¿la llegada de una captura dispara una **notificación local**? (a) sí — el usuario se entera en el momento y la confirma en caliente, cuando todavía recuerda la compra; pero significa que la app le manda una notificación **cada vez que el banco le manda una**, duplicando el ruido que ya recibe; (b) no, solo el indicador dentro de la app — silencioso y respetuoso, pero las capturas se acumulan y se despachan en frío, cuando ya no se acuerda de qué fue; (c) resumen agrupado (una sola al día / al llegar a N pendientes). Es preferencia del usuario en cualquier caso, con default conservador.

### HU-05 — Despachar una captura pendiente (confirmar / editar / descartar)
Como usuario quiero revisar cada captura y decidir si la registro, la corrijo o la boto, para que solo entren a mis cuentas movimientos que reconozco.

**Criterios de aceptación:**
- **Confirmar nunca es a ciegas.** Despachar abre siempre el **formulario de transacción existente** (`../fase-1/03-transacciones.md`) pre-llenado con lo extraído. Es el mismo formulario, con las mismas validaciones — no una pantalla paralela con reglas propias. El usuario puede aceptar sin cambiar nada, pero **después de ver** lo que va a registrar.
- Campos pre-llenados: `amountMinor`, `currency`, `date`, `accountId` (si se pudo sugerir), `note` (compuesta solo de campos extraídos — ver la regla de nota sugerida en HU-03, nunca el texto crudo de la notificación), `type`. **`categoryId` viene vacío** salvo aprendizaje (HU-06), y sigue siendo **obligatorio** para `income`/`expense` según HU-01 de `03-transacciones.md` — la app no registra un gasto sin categoría solo porque venga de una notificación.
- Al guardar se crea la `Transaction` con **`source = notification`** (valor que ya existe en el enum `TxSource`, `lib/core/database/app_database.dart:46`, y que hoy nunca se produce en código). El detalle de la transacción lo muestra como "Notificación bancaria" (string `transactionSourceNotification` ya existente).
- La captura pasa a `status = confirmed`, guarda el `transactionId` resultante y desaparece de la bandeja. `updatedAt` se actualiza en la escritura.
- **Descartar** marca `status = discarded`, no borra la fila de inmediato: permite deshacer con `Snackbar` ("Captura descartada · Deshacer"), coherente con el resto de la app. Descartar **no** crea ninguna transacción.
- Se puede **descartar en lote** (ej. "descartar todas las de este día"); **no existe "confirmar todas"** — sería N confirmaciones ciegas, la misma restricción no negociable que en pagos programados (HU-03 de `../fase-1/09-pagos-programados.md`). Un flujo de revisión guiada una-por-una sí es aceptable.
- Si al despachar el usuario cambia la cuenta o la categoría, ese cambio alimenta el aprendizaje de HU-06.
- El usuario **nunca puede quedar bloqueado**: si no hay cuentas activas, aplica el puente de `../fase-1/15-gate-cuenta.md` (ofrecer crear la cuenta y continuar), nunca un botón gris.

### HU-06 — Que la app aprenda mis cuentas y mis comercios
Como usuario quiero no tener que decirle a la app en cada compra que `*1234` es mi tarjeta de crédito y que `EXITO` es mercado, para que despachar sea de un toque después de las primeras veces.

**Criterios de aceptación:**
- Cuando el usuario confirma una captura eligiendo cuenta, la app recuerda la asociación **pista de tarjeta → cuenta** y la sugiere en adelante.
- Cuando el usuario confirma una captura eligiendo categoría, la app recuerda **comercio → categoría** y la pre-llena en adelante.
- Toda sugerencia aprendida es **editable y visible como sugerencia**, nunca un valor impuesto en silencio. Cambiarla re-entrena la asociación.
- El aprendizaje es **privado de cada usuario**: no se comparte con nadie ni se agrega para entrenar nada. Sincroniza con la cuenta del usuario igual que el resto de sus datos, para que un teléfono nuevo no empiece de cero.
- Debe existir una forma de **olvidar** lo aprendido (por asociación o todo), junto al borrado de datos de HU-08.

**Pendiente de decidir:** ¿cómo se modela el mapeo tarjeta → cuenta? (a) **columna nueva en `Accounts`** con los últimos 4 dígitos, editable desde el formulario de cuenta — explícito, el usuario lo configura una vez y funciona desde la primera notificación; a cambio, mete un dato de instrumento de pago en una tabla que hoy es agnóstica, y ese dato **sí sincroniza** a Supabase; (b) **tabla de aprendizaje aparte**, poblada solo al confirmar — no toca `Accounts` y mantiene el dato acotado a esta feature, pero la primera captura de cada tarjeta siempre exige elegir cuenta a mano; (c) ambas. Afecta directamente la migración (HU esquema).

### HU-07 — No registrar dos veces lo mismo (deduplicación)
Como usuario quiero que si ya anoté la compra a mano, la app no me la vuelva a meter cuando revise la bandeja, para que mi saldo no quede inflado al doble.

**Criterios de aceptación:**
- Al despachar (o al mostrar la captura en la bandeja), la app busca **transacciones ya existentes** que puedan ser el mismo movimiento: mismo `amountMinor`, misma `currency` y misma dirección, dentro de una **ventana de tiempo corta** alrededor de la fecha de la captura (resuelta más abajo: mismo día calendario local), y con cuenta compatible **como sugerencia**, no como requisito.
- Si hay candidata, la captura se muestra **marcada como posible duplicado**, con la transacción existente visible al lado (fecha, cuenta, categoría, nota) para que el usuario compare.
- Las acciones ante un posible duplicado son: **"Es la misma"** (descarta la captura y opcionalmente enriquece la transacción existente con el comercio detectado, marcando su origen), o **"Es otra compra"** (sigue el flujo normal de confirmación).
- **La app nunca fusiona ni descarta automáticamente.** Un falso positivo de deduplicación borra un gasto real y descuadra el saldo sin dejar rastro, que es peor que el duplicado que pretende evitar.
- También se deduplica contra **otras capturas pendientes**: algunos bancos notifican dos veces el mismo movimiento (autorización y liquidación). Dos capturas del mismo emisor, mismo monto y a pocos minutos se presentan agrupadas, no como dos filas independientes.
- **Deduplicación entre emisores distintos — billetera vs. banco (decisión 2026-08-27).** Un pago con Google Wallet genera **dos** notificaciones de apps distintas: la de Google Wallet y la del banco emisor de la tarjeta usada. Con la regla anterior (que exige mismo emisor) se colarían como dos capturas independientes. Por eso el agrupamiento **no puede condicionarse a que el `sourcePackage` coincida**: dos capturas de emisores distintos, mismo `amountMinor` y misma `currency`, dentro de una ventana **muy corta** (minutos — el pago NFC y el aviso del banco son prácticamente simultáneos), se presentan **agrupadas como un solo movimiento propuesto**, no como dos.
  - Al agrupar, la captura de la **app del banco** es la que manda para la pista de cuenta (`accountHint`), porque identifica la tarjeta real; la de la **billetera** suele traer mejor nombre de comercio. La agrupación puede tomar el mejor campo de cada una, pero **nunca inventa** un dato que ninguna de las dos trajo.
  - Sigue aplicando la regla general: **la app nunca fusiona ni descarta automáticamente sin mostrar**. Agrupar en la UI no es confirmar; el usuario ve un solo movimiento propuesto y sigue teniendo que despacharlo (HU-05).
  - Este caso es de **alta confianza** (misma cantidad, mismo instante, emisores complementarios conocidos), a diferencia de la deduplicación contra transacciones manuales, que es heurística. Puede tratarse con una ventana más estricta y agrupación visual directa, mientras que el caso manual solo se marca como "posible duplicado".
- Deduplicar contra una transacción `source = scheduled` ya generada (`../fase-1/09-pagos-programados.md`) sigue la misma regla: se sugiere, no se aplica solo.

**Ventana y criterio de match — resuelto (2026-11-12).** Se descartó la ventana amplia de ±48 h que se había evaluado antes: con ella, dos movimientos distintos del mismo monto a 41 horas de distancia se marcaban como "posible duplicado" (caso real: un aviso de Nu por $20.000 contra un gasto de $20.000 registrado dos días antes), y la tarjeta comparaba cosas que no podían ser el mismo movimiento. El criterio es: mismo `amountMinor`, misma `currency`, misma dirección, y **el mismo día calendario local del aviso**, con **2 horas de gracia** para el cruce de medianoche y los avisos demorados. El match **no exige** que coincida la cuenta: la cuenta de la captura es una sugerencia (HU-03) y una cuenta distinta no es evidencia contra el duplicado; solo se nombra en la línea de veredicto cuando coincide. La distancia se presenta humanizada en la tarjeta (minutos, horas o días; nunca "2468 minutos"). Costo aceptado: no se marca el doble registro en el que el usuario le puso a la transacción una fecha de otro día; se prioriza la precisión porque el aviso es solo una marca y cada falso positivo erosiona la confianza en la bandeja.

### HU-08 — Privacidad, transparencia y borrado
Como usuario quiero saber exactamente qué ve la app de mis notificaciones y poder borrarlo, porque le acabo de dar el permiso más invasivo de mi teléfono.

Esta es la HU más sensible de toda la app. Un `NotificationListenerService` recibe **todas** las notificaciones del dispositivo: mensajes, correos, apps de salud, apps de citas. El sistema no permite suscribirse solo a unas cuantas; el filtrado es responsabilidad de la app.

**Criterios de aceptación (todos obligatorios, ninguno negociable):**
- **Filtrado por `packageName` en el primer punto de entrada.** La notificación de una app no habilitada (HU-02) se descarta **antes** de leer título, texto o extras. No se registra, no se loguea, no se cuenta.
- **Cero persistencia de contenido no bancario.** Ninguna notificación fuera del catálogo activo puede llegar nunca a la base de datos, a un log, a un archivo temporal, a un crash report ni a analítica. El redactor de Sentry (`lib/core/crash/sentry_redaction.dart`) debe cubrir explícitamente los campos de esta feature.
- **El contenido de las notificaciones no sale del dispositivo, porque no se guarda (retención cero, HU-03).** No hay llamada de red en el camino de captura: ni al backend propio, ni a analítica, ni a un servicio de parseo. Lo único que viaja después, por el sync normal de la app, son los **campos financieros ya estructurados** (ver la decisión de sync más abajo). Ambas promesas son verificables en el código y deben testearse.
- **Pantalla de transparencia** dentro de Ajustes: qué apps se están escuchando, cuántas capturas se han creado, qué campos se guardan y cuáles no, y un enlace a la política de privacidad.
- **Borrado bajo demanda:** una acción "borrar todas las capturas y lo aprendido" que deja la feature como recién instalada, sin desactivar el permiso ni tocar las transacciones ya confirmadas (esas ya son movimientos del usuario). El borrado de cuenta (requisito Apple/Google) debe arrastrar también estos datos.
- **Impacto documental obligatorio (bloqueante para el release):**
  - `docs/legal/politica-privacidad.md` debe describir el tratamiento: qué se lee, con qué base legal (consentimiento explícito y revocable), qué se almacena, dónde (dispositivo) y por cuánto tiempo.
  - `docs/legal/declaraciones-tiendas.md:165` y `docs/legal/AUDITORIA.md:649` **hoy declaran ante las tiendas que la app no tiene captura por voz/OCR/IA**, apoyándose en que `lib/features/capture/` está vacío. **Esa declaración deja de ser cierta con esta feature y debe actualizarse antes de publicar**, junto con el Data Safety de Google Play.
  - `android/app/src/main/AndroidManifest.xml` **hoy no declara ningún `uses-permission`**. Esta feature introduce el primero de la app (el `<service>` con `BIND_NOTIFICATION_LISTENER_SERVICE`), lo que cambia la ficha de permisos visible en la tienda.

**`PendingCaptures` sincroniza vía PowerSync (decisión 2026-08-17).** La tabla usa el mixin `_SyncColumns` y sincroniza como el resto del esquema — sin excepciones al patrón. El usuario que revisa la bandeja desde otro dispositivo ve las mismas pendientes, y cambiar de teléfono no pierde capturas sin despachar. Las transacciones confirmadas sincronizan siempre, como cualquier otro movimiento.

**Consecuencia (obligatoria en la política de privacidad):** hay que **declarar que metadatos derivados de notificaciones bancarias salen del dispositivo** y se almacenan en Supabase — monto, comercio, fecha, emisor y cuenta inferida. La promesa deja de ser "nada sale del dispositivo" y pasa a ser la formulación precisa: **el contenido de las notificaciones no se envía a ningún servidor porque no se guarda en ninguna parte** (retención cero, HU-03); lo que sincroniza son los datos financieros ya estructurados, exactamente el mismo tipo de dato que una transacción registrada a mano.

Esa formulación **solo se sostiene gracias a la decisión de retención cero**: si el texto crudo se guardara, sincronizarlo significaría subir a un servidor el contenido literal de las notificaciones del teléfono, y ninguna redacción de la política haría eso aceptable. Las dos decisiones se toman juntas y no deben revisarse por separado.

### HU-09 — Revocación, degradación y estado del servicio
Como usuario quiero poder apagar esto cuando quiera, y que la app me diga si dejó de funcionar, para no creer que estoy cubierto cuando no lo estoy.

**Criterios de aceptación:**
- **Revocar desde el sistema:** el usuario puede quitar el acceso a notificaciones en Ajustes de Android sin avisarle a la app. La app debe **verificar el estado real del permiso en cada arranque** (y al volver a foreground), no confiar en una bandera guardada.
- Al detectar que el permiso se revocó: se deja de capturar, se comunica el estado sin drama ni insistencia ("La lectura de notificaciones está desactivada"), y se ofrece reactivarla. **No se borran** las capturas pendientes ya existentes: el usuario todavía puede despacharlas.
- **Revocar desde la app:** debe existir un interruptor propio que detiene la captura sin obligar a ir a Ajustes del sistema. Apagarlo pregunta si además quiere borrar lo capturado (HU-08).
- El servicio puede ser matado por el sistema (optimización de batería, fabricantes con políticas agresivas — Xiaomi, Huawei, Samsung). La app **no promete** capturar el 100%: la ayuda debe decir que si algo no llegó, se registra a mano, y la app nunca presenta la captura como cobertura garantizada.
- **Ninguna cifra de la app depende de esta feature.** Si el servicio no corrió en tres días, los saldos, presupuestos y gráficas siguen siendo exactamente igual de correctos, porque solo cuentan transacciones confirmadas.
- Desinstalar/reinstalar la app pierde el permiso; el flujo de HU-01 vuelve a aplicar.

### HU-10 — Higiene de la bandeja
Como usuario quiero que la bandeja no se vuelva un basurero de 300 capturas viejas, para que revisarla siga siendo útil.

**Criterios de aceptación:**
- Las capturas pendientes con cierta antigüedad se presentan visualmente diferenciadas (atenuadas o agrupadas bajo "Antiguas"), sin desaparecer solas.
- Existe una acción explícita de "descartar todas las anteriores a [fecha]", reversible con `Snackbar`.
- Las capturas en `status = discarded` se purgan definitivamente pasada la ventana de deshacer (borrado físico, no `deletedAt`: no hay valor en conservar el rastro de algo que el usuario dijo que no era suyo, y sí hay costo de privacidad).
- La bandeja nunca bloquea el uso del resto de la app ni interrumpe con modales por acumulación.

**Pendiente de decidir:** ¿caducan solas las capturas pendientes no despachadas? (a) **nunca** — el usuario tiene el control total y nada se pierde, pero la bandeja crece sin límite y el indicador se vuelve ruido que se aprende a ignorar; (b) **caducan a 30 días** — bandeja siempre manejable y menos dato sensible retenido, pero un usuario que se ausenta un mes pierde capturas reales sin haberlo pedido; (c) **caducan a 90 días** — punto medio. En cualquier caso, caducar significa **descartar**, jamás registrar automáticamente.

## Reglas de negocio y edge cases

- **Nada se registra sin confirmación humana.** No existe ni existirá un modo "registrar automáticamente lo que detecte". Es la regla central de la feature.
- **Una captura pendiente no es dinero.** No afecta saldos, presupuestos (`../fase-1/06-presupuestos.md`), metas, deudas, gráficas (`../fase-1/10-graficas-informes.md`) ni "disponible para gastar", en ningún estado intermedio — **tampoco cuando se muestra como fila fantasma en el listado de transacciones** (HU-04, decisión 2026-08-27). Verse en el listado es una decisión de UI, no una promoción a `Transaction`.
- **`amountMinor` siempre entero positivo en centavos**, también en `PendingCaptures`. El signo lo determina el `type`, nunca un monto negativo (`CLAUDE.md`).
- **IDs UUID en texto** (`clientDefault`), nunca autoincrement, también en la tabla nueva. **`updatedAt` se actualiza en cada escritura**, en el repositorio.
- El origen `notification` es un **hecho histórico**: `source` no es editable desde el formulario de edición (HU-04 de `../fase-1/03-transacciones.md`), aunque la transacción se haya modificado por completo al confirmarla.
- El parseo local **no puede ser reemplazado ni condicionado** por el parseo con LLM de Fase 4. El LLM entra como un enriquecedor opcional sobre la captura ya creada; si no está disponible, no lo tiene contratado o falla, el flujo local se comporta exactamente igual.
- **Tono:** la bandeja nunca reprocha ("llevas 12 gastos sin revisar"). Comunica en positivo y en términos de progreso (`CLAUDE.md`).
- **Sin cuentas activas** aplica el puente de `../fase-1/15-gate-cuenta.md`: se puede capturar y acumular en la bandeja, pero confirmar exige una cuenta, y la app ofrece crearla en el momento.
- **Sensible al idioma y al país:** las reglas se escriben para es-CO. Un usuario en otro país con un banco no cubierto ve la feature disponible pero sin emisores en el catálogo; la pantalla debe explicarlo sin hacerlo sentir un error de la app.

## Riesgo de política de Google Play (explícito, no diferible)

`docs/Plan_Monetizacion_y_Tecnico.md` §9 y §10 lo listan como riesgo abierto: **el acceso a notificaciones está muy restringido por Google Play**; el plan exige "declarar y justificar el uso" y **"no depender solo de esa vía"**, con voz/OCR como alternativa.

**La tensión que introduce el orden de construcción.** Se decidió construir esta feature **primero** dentro de Fase 2, por ser el diferenciador. Eso significa que durante un tiempo el repositorio tendrá el permiso más riesgoso del catálogo **sin** las alternativas que el propio plan exige como respaldo (`17-captura-voz.md` y `18-captura-ocr.md` aún no existen). Si esa situación llegara a producción, un rechazo de Google dejaría a la app **sin ninguna captura sin fricción**, no con una menos. La decisión de lanzamiento de más abajo resuelve la tensión separando **orden de construcción** de **orden de publicación**: se construye primero, pero no se publica sola.

**Mitigaciones que quedan (obligatorias):**
- **La feature es aditiva y desacoplada.** Poder eliminar por completo `NotificationListenerService`, su permiso y su entrada de UI **sin romper nada más** es un requisito de arquitectura, no una recomendación. La bandeja y `PendingCaptures` deben poder sobrevivir para alimentarse de otras fuentes de captura, o desaparecer limpiamente.
- **Ninguna promesa de producto depende de esta vía.** Ni el onboarding, ni la ficha de tienda (`docs/marketing/store-listing/`), ni la propuesta de valor pueden construirse sobre "tus gastos se registran solos". Si el texto de tienda lo promete y Google lo remueve, el problema pasa de técnico a comercial.
- **Declaración de uso preparada antes de subir el build:** justificación del caso de uso (finanzas personales, procesamiento local, consentimiento explícito por app), el video de demostración que Play suele pedir y el Data Safety actualizado. Sin esto listo, no se sube.
- **Voz y OCR son bloqueantes del release público**, no "las siguientes en la fila": son el plan B que el plan técnico exige y sin ellas esta feature no sale (ver la condición de cierre abajo).

**La feature va activa desde el primer release público (decisión 2026-08-17).** Se asume el riesgo de que un rechazo por esta vía afecte la publicación completa, a cambio de validar el diferenciador con usuarios reales desde el día uno. No se lanza detrás de bandera ni en canal cerrado.

**Condición de coherencia con §9 del plan — criterio de cierre, no recomendación.** El plan exige "no dependas solo de esa vía". La decisión anterior solo es compatible con esa mitigación si se cumple:

> **Esta feature no puede publicarse sola.** El release público que la incluya debe llevar **voz (`17-captura-voz.md`) y OCR (`18-captura-ocr.md`) ya funcionando**, no planeados. Construirla primero define el **orden de desarrollo**, no el orden de publicación.

- Si Google remueve o rechaza el acceso a notificaciones con voz y OCR en producción, el usuario pierde una vía de captura y conserva dos. Ese es el escenario que el plan considera aceptable.
- **Si por cualquier motivo se publicara antes que voz y OCR, se estaría incumpliendo la mitigación del plan** y esta decisión **debe reabrirse** antes de subir el build — no se resuelve con una nota ni con un "lo hacemos en el siguiente release".
- El equipo de release verifica esta condición explícitamente en el checklist de publicación, junto con la declaración de uso y el Data Safety.

## Cambios de esquema requeridos (Drift)

Ejecutar vía `/drift-schema-change`.

**Reserva de versión (decisión 2026-08-17).** Por construirse primero dentro de Fase 2, esta feature toma **el primer número libre**, y `18-captura-ocr.md` toma el siguiente para su tabla `TransactionAttachments`. Ninguna de las dos debe tomar el número de la otra aunque cambie el orden de merge — quien llegue segundo rebasa, no reusa.

> **Verifica el número antes de escribir la migración, no lo copies de aquí.** Al **2026-08-27** el working tree está en **`schemaVersion` 30** (`lib/core/database/app_database.dart:968`, con bloques `if (from < 29)` y `if (from < 30)` ya presentes). Con ese estado, **esta feature tomaría 30 → 31 y OCR 31 → 32**. (La estimación anterior de este doc — 28 → 29 — quedó obsoleta en diez días, que es justo la razón de esta advertencia.) Lee el `schemaVersion` vigente en el momento de implementar y toma el siguiente libre. Dos features reclamando la misma versión producen una base local que se cree migrada sin estarlo, y ese fallo es silencioso.

- **Tabla nueva `PendingCaptures`** (con el mixin `_SyncColumns`: `id` UUID, `createdAt`, `updatedAt`, `deletedAt`, `tombstonedAt`) — **sincroniza vía PowerSync como el resto del esquema** (decisión 2026-08-17, HU-08):
  - `source` (texto, `TxSource`) — `notification` en esta feature; la tabla queda lista para reusarse desde voz/OCR si se decide unificar la bandeja.
  - `sourcePackage` (texto) — `packageName` del emisor.
  - `sourceRuleId` (texto, nullable) — regla que produjo la captura, para depuración.
  - `postedAt` (datetime) — cuándo llegó la notificación.
  - `amountMinor` (entero, obligatorio), `currency` (texto).
  - `entryType` (texto, `EntryType`) — `income`/`expense` inferido.
  - `merchantRaw` (texto, nullable) — comercio tal como se extrajo.
  - `accountHint` (texto, nullable) — últimos 4 dígitos u otra pista.
  - `suggestedAccountId` (texto, nullable, `references(Accounts, #id)`), `suggestedCategoryId` (texto, nullable, `references(Categories, #id)`).
  - `status` (texto, enum nuevo `CaptureStatus { pending, confirmed, discarded }`, guardado como texto para paridad con Postgres, igual que el resto de enums).
  - `transactionId` (texto, nullable, `references(Transactions, #id)`) — se llena al confirmar.
  - `duplicateOfTransactionId` (texto, nullable) — candidata de deduplicación detectada (HU-07).
  - **No existe ninguna columna de contenido literal de la notificación** (`rawText`, `title`, `bigText` o equivalente): retención cero, decisión 2026-08-17 (HU-03). `merchantRaw` guarda **solo el fragmento identificado como comercio**, no el mensaje. Añadir una columna de texto crudo más adelante exigiría reabrir esa decisión y la de sync juntas.
- **Aprendizaje (HU-06):** tabla nueva de asociaciones `merchant → categoryId` y `accountHint → accountId`, o columna de últimos-4 en `Accounts` — **depende del pendiente de HU-06**, resolver antes de escribir la migración.
- **`TxSource.notification` ya existe** en el enum (`app_database.dart:46`) y **no requiere cambio de esquema** para marcar el origen de la transacción confirmada. Hoy simplemente nunca se produce en código.
- **Paridad Supabase/PowerSync (regla de `CLAUDE.md`, ahora obligatoria):** subir `schemaVersion` **no** migra Postgres. Como `PendingCaptures` sincroniza, hace falta el `CREATE TABLE` explícito en **prod y dev**, las sync rules de PowerSync y el RLS por usuario; sin eso el sync queda quarantined con `PGRST204`. La tabla de aprendizaje de HU-06 sigue la misma regla.

  > **Incidente real (2026-11-07): la "sync rule" de esta tabla nunca se agregó al stream y eso borra las capturas del dispositivo.** Con el build release y sesión iniciada, la captura se insertaba y se veía ~1 segundo en el Centro de avisos, y después desaparecía para siempre: al terminar de subirla, PowerSync la elimina del SQLite local porque no está en ningún stream (usa `ps_updated_rows` para borrar "las filas locales que faltan en los datos sincronizados", <https://docs.powersync.com/client-sdks/advanced/local-only-usage>). Falta `SELECT * FROM pending_captures WHERE user_id = auth.user_id()` (y la equivalente de `merchant_category_learning`) en el stream `user_data` de **dev y prod**, desplegada. Diagnóstico completo: `docs/dev-runs/capturas-desaparecen-al-sincronizar.md`; decisión #27 de `../fase-1/05-auth-sync.md`. Ningún test del repo puede cubrirlo: la verificación requiere dispositivo con sesión + sync real.
- La migración es **aditiva**: no hay datos que migrar.

## Fases de entrega

1. **Núcleo capturable:** servicio Android + permiso (HU-01), catálogo y filtrado por emisor (HU-02), parseo local de 2-3 bancos es-CO (HU-03), tabla `PendingCaptures`, bandeja mínima (HU-04) y despacho al formulario existente (HU-05). Con esto la feature ya entrega valor.
2. **Confianza:** deduplicación (HU-07), privacidad/transparencia y borrado (HU-08), revocación y degradación (HU-09). **Bloqueantes para publicar**, no opcionales.
3. **Fricción cero:** aprendizaje de cuentas y comercios (HU-06), higiene de la bandeja (HU-10), ampliación del catálogo de emisores.
4. **Puerta de publicación:** el release público que incluya esta feature exige **voz y OCR funcionando** (ver "Riesgo de política de Google Play"). Es una condición de release, no una fase de esta feature.
5. **Fase 4 (fuera de este doc):** parseo con LLM como Nivel 1, encima de lo anterior y sin degradarlo. Solo sobre capturas **nuevas** — el histórico no es re-parseable por la retención cero de HU-03.
