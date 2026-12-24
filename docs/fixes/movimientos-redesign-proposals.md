# Propuestas de rediseño de Movimientos (#44-B)

**Estado:** propuestas para elegir; ninguna implementada todavía. Base: `dev` con los saldos
por cuenta ya visibles dentro de cada chip (`51663eed`). No se modificó el layout para estas
propuestas.

## Punto de partida

La pantalla actual, de arriba abajo, tiene: header `Movimientos`, fila de búsqueda + orden +
filtros, fila de chips de cuenta (ya con saldo), `PeriodStepper` a ancho completo, la lista
agrupada por día y el FAB; abajo sigue la barra de navegación. La fila de cuenta y el stepper
se colapsan al scrollear, pero en reposo ocupan dos filas completas antes de la lista.

Criterios para las tres: no perder búsqueda, orden, cuentas, periodo, filtros, totales, capturas
pendientes, FAB ni navegación; los saldos siguen a la vista; targets de 44×44; la app sigue
siendo local-first / Nivel 0.

## A · Cabecera única (recomendada)

```
┌─────────────────────────────────────────┐
│ Movimientos              ‹ Agosto 2026 ▸ │  ← periodo en la misma fila del título
│ [ 🔍 Buscar…                 ] [↕] [☰] │
│ × [Efectivo $4.500,50] [Bancolombia $4.500,50] │
│ 15 de julio                    2 movimientos │
│  ...                                       │
└─────────────────────────────────────────┘
```

- El `PeriodStepper` de ancho completo desaparece; su control pasa compacto a la derecha del
  título (mismo `PeriodStepper`/chevrones, ancho acotado). Si hay Presupuesto activo, el
  contexto (nombre del presupuesto) va como una línea pequeña debajo del título o dentro del
  pill, sin recuperar la fila completa.
- La fila de cuentas queda como está ahora: chips con saldo dentro; sigue colapsando al scroll.
- Búsqueda, orden, filtros, lista, totales, FAB y tab bar no cambian.
- **Gana:** una fila completa (~60 px) en reposo, sin esconder nada ni cambiar hábitos. **Costo/riesgo:**
  bajo; hay que resolver el ancho del título en 320 px y en modo enlace con botón de volver.
- Implementación: `TransactionsPage` deja de renderizar el stepper en el bloque colapsable y lo
  pasa como acción del header; el stepper debe aceptar un ancho máximo y el modo enlace tener
  un fallback (título más corto o label abreviado). Tests de scroll chrome y goldens a actualizar.

## B · Filtros bajo demanda

```
┌─────────────────────────────────────────┐
│ Movimientos                              │
│ [ 🔍 Buscar…                 ] [↕] [☰] │
│ [Agosto 2026 ▾]  [Todas las cuentas ▾]   │  ← solo un resumen; al tocar abre el sheet
│ 15 de julio                    2 movimientos │
│  ...                                       │
└─────────────────────────────────────────┘
```

- Desaparecen de la pantalla las dos filas de filtros (chips de cuenta y stepper). En su lugar
  queda una sola fila de resumen con dos disparadores: el periodo y las cuentas.
- Esa fila abre el `UnifiedFiltersSheet`, ampliado con una sección **Cuentas** (cada cuenta +
  saldo + check, multi-selección) y los controles de periodo que hoy ya viven en el sheet.
- Solo se muestra la fila de resumen cuando hay algún filtro activo distinto del default; en
  default puede quedar una línea muy baja o directamente `Filtros` (el botón del search row).
- **Gana:** es la más condensada (dos filas menos) y deja la lista como protagonista. **Costo:**
  cambiar una cuenta o un mes pasa a ser un tap más; el saldo de cada cuenta se ve al abrir el
  sheet y, si se muestra en la fila resumen, solo el de la cuenta elegida o el total.
- Contradice a propósito la decisión anterior de cuentas fuera del sheet: es la alternativa que
  prioriza calma visual. Requiere tocar `UnifiedFiltersCubit`/sheet y sus tests; esfuerzo M/L.

## C · Menos navegación visible: probar drawer

- Migrar la barra inferior a un drawer/hamburguesa libera ~80 px y deja más aire para una
  tarjeta de saldos por cuenta; se evaluó como la inquietud del reporte.
- **No la recomiendo:** esconder Inicio/Movimientos/Presupuestos/Metas/Más detrás de un menú
  agrega un tap a las tareas primarias, empeora el alcance con una mano y obliga a tocar el
  intento de deep links, el tutorial y los tests de shell. El problema medido en #44-B es de
  jerarquía/densidad de **esta** pantalla, no de la barra de tabs.
- Alternativa dentro de la barra actual: auto-ocultarla al scrollear la lista (igual que el FAB)
  y recuperarla al subir. Lo dejaría como experimento aislado, no como parte de este rediseño.

## Recomendación y siguiente paso

Hacer **A** primero (S/M, bajo riesgo, ahorra una fila sin perder accesos) y, solo si querés
más calma todavía, evaluar **B** con Pencil. El drawer (C) queda descartado salvo que el
problema sea navegación global, que no es lo que reporta el issue.
