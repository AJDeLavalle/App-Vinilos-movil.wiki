**Equipo:** Oozma Kappa — Grupo 01 · **Sprint:** 2 (02 al 15 de noviembre de 2026)  
**Fecha de la retrospectiva:** 17 de noviembre de 2026 · **Facilitador:** Leonardo Augusto Mora Salazar (Scrum Master)  
**Participantes:** Antonio José De Lavalle (Product Owner), Diego Felipe Montoya (Developer), Juan Diego Trujillo (Developer), Leonardo Augusto Mora (Scrum Master)  
**Metodología:** Retrospectiva Estrella de Mar (Starfish)

## 1. Objetivo

Comparar la estimación del Sprint 2 con la ejecución real, valorar el comportamiento del equipo y convertir los hallazgos en decisiones verificables para el Sprint 3. Antes de la retrospectiva cada integrante diligenció la auto y coevaluación del curso.

## 2. Estimación frente a ejecución real

| HU | Descripción | SP planeados | SP reales | Evidencia de DoD | Estado |
|---|---|---:|---:|---|---|
| HU03 | Listado de artistas | 2 | 2 | PR #61/#63, CP-17 a CP-20 | Done |
| HU04 | Detalle de artista | 3 | 3 | PR #60, CP-12 a CP-16 | Done |
| HU07 | Crear álbum | 5 | 5 | PR #62/#65, CP-21 a CP-29, CP-37 | Done |
| **Compromiso** | **3 HU** | **10** | **10** | 43/43 E2E, 100/100 unitarias, Lint 0 | **100 %** |
| HU05 | Listado de coleccionistas | 0 | 2 | PR #63, CP-30 a CP-32 | Adelantada |
| HU06 | Detalle de coleccionista | 0 | 3 | PR #63, CP-33 a CP-36 | Adelantada |
| HU08 | Asociar tracks | 0 | 5 | PR #66, CP-38 a CP-43 | Adelantada |
| **Adelanto** | **3 HU** | **0** | **10** | Release `v2.0-sprint2` | **+10 SP** |
| **Total** | **6 HU en el sprint** | **10** | **20** | Merge #87 sobre `main` | **200 %** |

La estimación del alcance comprometido fue acertada (10/10 SP). La desviación positiva se originó en la decisión de adelantar HU05, HU06 y HU08 del Sprint 3, no en una mejora de productividad. Ese trabajo extra no se registró en el tablero ni se renegoció con el Product Owner en un acta.

## 3. Gráfica de velocidad — Burndown Chart

Una HU cuenta como terminada el día en que su PR entra a `develop` (Definición de Done). Las fechas salen de los PRs del repositorio.

```mermaid
xychart-beta
    title "Burndown Chart - Sprint 2 (Oozma Kappa)"
    x-axis ["02/11", "03/11", "04/11", "05/11", "06/11", "07/11", "08/11", "09/11", "10/11", "11/11", "12/11", "13/11", "14/11", "15/11"]
    y-axis "Story Points pendientes" 0 --> 10
    line [10, 9.23, 8.46, 7.69, 6.92, 6.15, 5.38, 4.62, 3.85, 3.08, 2.31, 1.54, 0.77, 0]
    line [10, 10, 10, 10, 7, 7, 7, 7, 7, 7, 7, 7, 0, 0]
```

*Primera línea: ideal. Segunda línea: real.*

| Fecha | HU terminada | Evidencia | SP pendientes |
|---|---|---|---:|
| 02/11 | — | Inicio del sprint | 10 |
| 06/11 | HU04 (3 SP) | PR #60 a `develop` | 7 |
| 14/11 | HU03 (2 SP) y HU07 (5 SP) | PR #63 y PR #65 a `develop` | 0 |
| 14/11 | Fuera del compromiso: HU05, HU06 y HU08 (10 SP) | PR #63 y PR #66 a `develop` | — |

**Velocidad:** Sprint 1 = 6 SP. Sprint 2 = 10 SP comprometidos y aceptados (100 %), más 10 SP adelantados del Sprint 3.

```mermaid
xychart-beta
    title "Velocidad por sprint (Oozma Kappa)"
    x-axis ["Sprint 1", "Sprint 2"]
    y-axis "Story Points" 0 --> 20
    bar "Terminados" [6, 20]
    line "Comprometidos" [6, 10]
```

*Barras: SP terminados. Línea: SP comprometidos. Sprint 1 según la [Retrospectiva del Sprint 1](Retrospectiva-del-Sprint-1-—-Iteración-No.-1); Sprint 2 según la tabla de la sección 2.*

**Lectura de la velocidad:** en el Sprint 1 el equipo terminó justo lo comprometido (6 de 6 SP); en el Sprint 2 duplicó el compromiso (20 de 10 SP), pero los 10 SP extra son HU adelantadas del Sprint 3 (HU05, HU06 y HU08), no una mejora de productividad.

**Lectura de la gráfica:** la línea real se quedó en 7 SP durante ocho días y cayó a cero el 14 de noviembre. Las HU03 y HU07 estaban desarrolladas antes, pero sus PRs dependían unos de otros y se integraron juntos en la noche del 14, junto con las HU adelantadas y las micro-optimizaciones (PR #74 a #79). El equipo cumplió el compromiso, pero repitió lo que la retrospectiva del Sprint 1 pedía evitar: concentrar la integración al final del sprint y no actualizar el burndown durante el sprint.

## 4. Retrospectiva Estrella de Mar

| Categoría | Valoración del grupo | Decisión derivada |
|---|---|---|
| **Seguir haciendo** | Revisión de código entre pares: PR #68 corrigió DEF-03 a DEF-06 antes del release. GitFlow con release etiquetada y 43/43 pruebas en API 22, 29 y 37. | Mantener PR aprobado y la matriz de tres APIs. |
| **Dejar de hacer** | Aceptar trabajo de otro sprint sin acta de renegociación; dejar enlaces de retrospectiva apuntando a la raíz del wiki. | Toda expansión requiere acta PO + SM y actualización del burndown. |
| **Empezar a hacer** | Registrar los SP pendientes por día y revisar el burndown en cada reunión. | Burndown del Sprint 3 con un corte por día. |
| **Hacer más** | Integrar PRs pequeños a `develop` durante el sprint; pruebas exploratorias y accesibilidad desde el inicio; comunicación anticipada de bloqueos. | Cada HU se integra apenas cumple la DoD, sin esperar al cierre. |
| **Hacer menos** | Concentrar integración, optimizaciones y correcciones en el último día (PR #63 a #79 el 14-nov). | Perfilamiento en dos cortes durante el sprint, no solo al cierre. |

## 5. Seguimiento de acuerdos del Sprint 1

| Acuerdo | Resultado en Sprint 2 | Conclusión |
|---|---|---|
| Actualizar issues al cambiar de estado | Parcial: defectos sí registrados; columnas irregulares | Mejorar |
| Revisar PR antes de integrar | Cumplido: 4 defectos corregidos en PR #68 | Mantener |
| Ejecutar pruebas durante el desarrollo | Cumplido: 43/43 en tres APIs | Mantener |
| Actualizar el burndown durante el sprint | No cumplido: la gráfica se reconstruyó al final | Acción A1 |
| Revisar estimaciones contra backlog | Cumplido en el compromiso; no se renegoció el adelanto de 3 HU | Acción A2 |
| Comunicar bloqueos anticipadamente | Parcial: DEF-07 documentado al cierre | Acción A5 |

## 6. Decisiones y plan de acción

| ID | Acción | Responsable | Indicador | Fecha |
|---|---|---|---|---|
| A1 | Registrar SP pendientes por día y publicar el burndown del Sprint 3 | LM / JT | Gráfica con un corte por día | Diario |
| A2 | Renegociar por escrito cualquier expansión de alcance | AJ | Acta con decisión y enlace al issue | Desde el planning |
| A3 | Checklist obligatorio de revisión de PR | DM / JT | 100 % de PRs aprobados; 0 defectos altos nuevos | Continuo |
| A4 | Pruebas exploratorias y accesibilidad desde el inicio del sprint | JT / AJ | 20 casos y checklist diligenciado | 26-nov |
| A5 | Mitigar o cerrar DEF-07 y escalarlo al backend | DM | Issue #83 cerrado o excepción aceptada por PO | 28-nov |
| A6 | Publicar la retrospectiva y la planeación, arreglar enlaces del wiki | LM | Enlaces activos desde la página del Sprint 3 | 22-nov |
| A7 | Rotar la facilitación de las reuniones | LM + equipo | Actas con dos facilitadores distintos | 28-nov |

## 7. Conclusión

El Sprint 2 cumplió el 100 % de lo comprometido y la revisión entre pares evitó defectos antes del release. El adelanto de 10 SP muestra capacidad, pero también dos debilidades: ese trabajo no se renegoció ni se registró, y la integración se concentró en el último día, lo que dejó el burndown sin uso durante el sprint. Para el Sprint 3 el equipo decide llevar el burndown a diario, formalizar los cambios de alcance, integrar cada HU apenas cumpla la DoD y adelantar accesibilidad y pruebas exploratorias.

**Participantes:** Antonio José De Lavalle Ospino, Diego Felipe Montoya Carpintero, Juan Diego Trujillo Montoya, Leonardo Augusto Mora Salazar.
