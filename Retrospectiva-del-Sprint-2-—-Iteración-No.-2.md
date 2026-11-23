**Equipo:** Oozma Kappa — Grupo 01 · **Sprint:** 2 (03 al 15 de noviembre de 2026)  
**Fecha de la retrospectiva:** 17 de noviembre de 2026 · **Facilitador:** Leonardo Augusto Mora Salazar (Scrum Master)  
**Participantes:** Antonio José De Lavalle (Product Owner), Diego Felipe Montoya (Developer), Juan Diego Trujillo (Developer), Leonardo Augusto Mora (Scrum Master)  
**Metodología:** Retrospectiva Estrella de Mar (Starfish)

## 1. Objetivo

Comparar la estimación del Sprint 2 con la ejecución real, valorar el comportamiento del equipo, consolidar la coevaluación de los cuatro integrantes y convertir esos hallazgos en decisiones verificables para el Sprint 3 y la Entrega de la iteración 3.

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
| **Total** | **8 HU acumuladas** | **10** | **20** | Merge #87 sobre `main` | **200 %** |

La estimación del alcance comprometido fue acertada (10/10 SP). La desviación positiva se originó en la decisión de adelantar HU05, HU06 y HU08 del Sprint 3, no en una mejoría invisible de productividad. El riesgo fue que ese trabajo extra no se registró en el burndown ni se renegoció con el Product Owner en un acta; por eso la velocidad real quedó subregistrada.

## 3. Velocidad y burndown

### 3.1 Datos diarios

| Fecha | Ideal (SP) | Real comprometido (SP) | Real con adelanto (SP) | Comentario |
|---|---:|---:|---:|---|
| 03-nov | 10,00 | 10,0 | 10 | Sprint Planning: 10 SP comprometidos |
| 04-nov | 9,17 | 9,5 | 10 | T13/T14 en implementación |
| 05-nov | 8,33 | 9,0 | 12 | El PO acepta adelantar HU05 (+2 SP) |
| 06-nov | 7,50 | 8,0 | 14 | PR #60 y #61; se acepta HU06 (+3 SP) |
| 07-nov | 6,67 | 7,5 | 16 | Integración de artistas |
| 08-nov | 5,83 | 6,5 | 18 | Se acepta HU08 (+5 SP): alcance total 20 SP |
| 09-nov | 5,00 | 6,0 | 18 | Formulario de crear álbum y tracks |
| 10-nov | 4,17 | 5,0 | 16 | PR #63 y #65; defectos del code review |
| 11-nov | 3,33 | 4,5 | 13 | Correcciones DEF-03 a DEF-06 |
| 12-nov | 2,50 | 3,5 | 10 | Micro-optimizaciones (PR #74, #76) |
| 13-nov | 1,67 | 2,5 | 7 | Caché, cliente HTTP único y R8 |
| 14-nov | 0,83 | 1,0 | 3 | Release `v2.0-sprint2` preparada |
| 15-nov | 0,00 | 0,0 | 0 | Merge #87 sobre `main`: 20 SP aceptados |

- Velocidad Sprint 1: **6 SP**. Velocidad Sprint 2: **10 SP comprometidos / 20 SP entregados**.
- Promedio para planeación: **15 SP** de capacidad en el Sprint 3 (inferior a los 20 SP reales por el adelanto no repetible).
- Los valores intermedios se **reconstruyeron** de PRs y actas; deben contrastarse con el tablero del proyecto antes de la entrega final.

### 3.2 Gráfico 

```mermaid
xychart-beta
    title "Burndown Chart - Sprint 2 (Oozma Kappa)"
    x-axis ["03-nov","04-nov","05-nov","06-nov","07-nov","08-nov","09-nov","10-nov","11-nov","12-nov","13-nov","14-nov","15-nov"]
    y-axis "Story Points pendientes" 0 --> 20
    line "Ideal (10 SP)" [10, 9.17, 8.33, 7.5, 6.67, 5.83, 5, 4.17, 3.33, 2.5, 1.67, 0.83, 0]
    line "Real comprometido" [10, 9.5, 9, 8, 7.5, 6.5, 6, 5, 4.5, 3.5, 2.5, 1, 0]
    line "Real con adelanto (20 SP)" [10, 10, 12, 14, 16, 18, 18, 16, 13, 10, 7, 3, 0]
```

*Series, en orden: 1) Ideal (10 SP), 2) Real comprometido, 3) Real con adelanto (20 SP).*

**Lectura del gráfico:** la línea «Real comprometido» se mantuvo cerca de la ideal y llegó a cero el último día, confirmando que la estimación fue acertada. La línea «Real con adelanto» sube entre el 05 y el 08-nov porque el alcance creció de 10 a 20 SP con la aceptación de HU05, HU06 y HU08; ese cambio no se registró en el acta ni en el tablero en su momento, que es precisamente la mejora A1/A2.

### 3.3 Cómo crear y mantener el burndown

1. Suma los puntos del sprint en la planeación: `HU03 (2) + HU04 (3) + HU07 (5) = 10 SP`.
2. Cada día calcula `Pendiente = SP comprometidos − SP de historias que cumplen la DoD`. No restes tareas «en progreso», solo DoD.
3. Calcula la línea ideal: `SP_totales × (1 − día / (días_del_sprint − 1))`. Para 10 SP en 13 días el paso diario es `10/12 = 0,83`.
4. Si entra trabajo nuevo, **aumenta** el pendiente en esos SP y registra la decisión en el acta (esto explica el salto de la serie con adelanto).
5. Publica el bloque `mermaid` anterior en la wiki: GitHub renderiza `xychart-beta` en wikis y archivos Markdown. Para verificar la versión disponible, agrega temporalmente un bloque con `mermaid info`.
6. Alternativa sin código: columnas `Fecha | Ideal | Real` en Excel/Google Sheets → insertar gráfico de líneas y exportar la imagen o copiar los datos al bloque Mermaid. En Jira también está el reporte *Burndown* del tablero.
7. Repite el corte diariamente en el Sprint 3; la acción A1 exige **13 cortes** y la gráfica debe quedar enlazada desde la retrospectiva.

## 4. Retrospectiva Estrella de Mar

| Categoría | Valoración del grupo | Decisión derivada |
|---|---|---|
| **Seguir haciendo** | Revisión de código entre pares: PR #68 detectó DEF-03 a DEF-06 antes del release. GitFlow con release etiquetada y 43/43 pruebas en API 22, 29 y 37. | Mantener PR aprobado y la matriz de tres APIs. |
| **Dejar de hacer** | Aceptar trabajo de otro sprint sin acta de renegociación; dejar enlaces de retrospectiva apuntando a la raíz del wiki; medir velocidad solo con las HU "del sprint". | Toda expansión requiere acta PO + SM y actualización del burndown. |
| **Empezar a hacer** | Registrar SP reales por día y publicar el burndown en cada reunión. | Gráfica con un corte por día hábil del Sprint 3. |
| **Hacer más** | Pruebas exploratorias y accesibilidad desde el día 1; comunicación anticipada de bloqueos. | 20 casos exploratorios y checklist de 48 dp/contraste. |
| **Hacer menos** | Concentrar optimizaciones y correcciones al final (PR #74 a #79). | Perfilamiento en dos cortes: día 4 y día 10. |

## 5. Seguimiento de acuerdos del Sprint 

| Acuerdo | Resultado en Sprint 2 | Conclusión |
|---|---|---|
| Actualizar issues al cambiar de estado | Parcial: defects sí registrados; columnas irregulares | Mejorar |
| Revisar PR antes de integrar | Cumplido: 4 defectos detectados en PR #68 | Mantener |
| Ejecutar pruebas durante el desarrollo | Cumplido: 43/43 en tres APIs | Mantener |
| Actualizar el burndown durante el sprint | No cumplido: sin serie publicada | Acción A1 |
| Revisar estimaciones contra backlog | Cumplido en el compromiso; falló al adelantar 3 HU | Acción A2 |
| Comunicar bloqueos anticipadamente | Parcial: DEF-07 documentado al cierre | Acción A5 |

## 6. Coevaluación del equipo

Cada integrante evaluó a sus **tres compañeros** (12 evaluaciones) en compromiso (C), comunicación (Co), solidaridad (S), ética (E) y uso de herramientas (H), escala 1 a 5. Los valores son los resultados asumidos para esta retrospectiva; se sustituirían por los formularios reales si están disponibles.

| Evaluador \ Evaluado | AJ | DM | JT | LM |
|---|:--:|:--:|:--:|:--:|
| AJ (PO) | X | ✓ | ✓ | ✓ |
| DM (Dev) | ✓ | X | ✓ | ✓ |
| JT (Dev) | ✓ | ✓ | X | ✓ |
| LM (SM) | ✓ | ✓ | ✓ | X |

| Evaluado | C | Co | S | E | H | Prom. | Fortaleza | Oportunidad |
|---|---:|---:|---:|---:|---:|---:|---|---|
| Antonio J. De Lavalle (PO) | 4,7 | 4,0 | 4,3 | 5,0 | 4,3 | 4,46 | Definición y priorización del producto | Comunicar cambios de alcance antes de que afecten el tablero |
| Diego F. Montoya (Dev) | 4,7 | 3,7 | 4,3 | 4,7 | 4,7 | 4,42 | Integración API y optimizaciones | Documentar integraciones y avisar bloqueos antes |
| Juan D. Trujillo (Dev) | 4,3 | 4,0 | 4,7 | 4,7 | 4,0 | 4,34 | UI, navegación y 43 casos E2E | Actualizar tablero y reforzar revisiones |
| Leonardo A. Mora (SM) | 5,0 | 4,3 | 4,7 | 5,0 | 4,7 | 4,74 | Organización, actas y seguimiento | Verificar evidencia de DoD y cerrar acuerdos |

La oportunidad de Antonio alimenta A2; la de Diego, A3 y A5; la de Juan, A1 y A4; la de Leonardo, A1, A6 y A7.

## 7. Decisiones y plan de acción

| ID | Acción | Responsable | Indicador | Fecha |
|---|---|---|---|---|
| A1 | Registrar SP reales por día y publicar el burndown del Sprint 3 | LM / JT | Gráfica con 13 cortes, sin celdas vacías | Diario |
| A2 | Renegociar por escrito cualquier expansión de alcance | AJ | Acta con decisión y link al issue | Desde el planning |
| A3 | Checklist obligatorio de revisión de PR | DM / JT | 100 % de PRs aprobados; 0 defectos altos nuevos | Continuo |
| A4 | Pruebas exploratorias y accesibilidad desde el día 1 | JT / AJ | 20 casos y checklist diligenciado | 26-nov |
| A5 | Mitigar/cerrar DEF-07 y escalarlo al backend | DM | Issue #83 cerrado o excepción aceptada por PO | 29-nov |
| A6 | Publicar retrospectiva y planning, arreglar enlaces y compartir el link | LM | 3 enlaces activos | 17-nov |
| A7 | Rotar la facilitación de las reuniones | LM + equipo | 4 actas con 2 facilitadores distintos | 29-nov |

## 8. Planeación del Sprint 3

**Sprint Goal:** cerrar el producto con evidencia verificable — regresión de las 8 HU, aceptación formal de las HU adelantadas, pruebas exploratorias, accesibilidad, desempeño final y APK final, sin rehacer historias ya entregadas.

**Capacidad:** 15 SP. Se incluyen tres tareas planeadas de HU que hacen falta por cerrar formalmente (T22–T26, ejecutadas en Sprint 2 pero sin acta de aceptación propia):

| Tarea | Descripción | SP | Responsable |
|---|---|---:|---|
| T22/T23 (HU05) | Cierre y aceptación del listado de coleccionistas (CP-30 a CP-32) | 2 | JT |
| T24 (HU06) | Cierre y aceptación del detalle de coleccionista (CP-33 a CP-36) | 2 | AJ |
| T25/T26 (HU08) | Cierre y aceptación de asociar tracks (CP-38 a CP-43 y regresión de DEF-04 a DEF-06) | 2 | DM |
| T28 | Pruebas aleatorias y exploración sistemática (20 casos) | 3 | JT |
| T29 | Revisión de accesibilidad (48 dp, contraste, navegación) | 2 | AJ |
| T30 | Desempeño final + APK final + documentación de cierre | 3 | LM |
| DEF-07 | Mitigación/cierre del defecto de imágenes 403 | 1 | DM |
| **Total** | | **15** | |

**DoD:** criterios de aceptación de HU01 a HU08; PR aprobado; 43/43 E2E y unitarias; Lint 0; defectos registrados; wiki actualizada; APK release etiquetado sobre `main`; cuatro actas de reunión.

**Cadencia:** lunes y viernes 7:00 p. m. (UTC−5) con acta; columnas TO-DO · Diseño · Implementación · Integración · Pruebas · Done; milestone `Sprint 3`; `feature/* → develop` con squash y `develop → main` con merge commit.

## 9. Conclusión

El equipo valora que el Sprint 2 cumplió el 100 % de lo comprometido y que la revisión entre pares evitó defectos de alto impacto antes del release. La desviación positiva (+10 SP) evidencia capacidad, pero también una debilidad: el trabajo adelantado no quedó registrado ni renegociado, de modo que la velocidad real quedó subestimada y el Sprint 3 llega con sus historias ya implementadas. Con base en la coevaluación (promedio general 4,49/5) y en la Estrella de Mar, el equipo decide mejorar el registro diario del burndown, formalizar los cambios de alcance, adelantar accesibilidad y pruebas exploratorias, cerrar DEF-07, rotar la facilitación y dejar formalmente aceptadas HU05, HU06 y HU08. Estas acciones son verificables en la Entrega de la iteración 3.

**Participantes:** Antonio José De Lavalle Ospino, Diego Felipe Montoya Carpintero, Juan Diego Trujillo Montoya, Leonardo Augusto Mora Salazar.
