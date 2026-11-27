
**Equipo:** Oozma Kappa — Grupo 01 · **Sprint:** 3 (17 al 27 de noviembre de 2026)
**Fecha de la retrospectiva:** 27 de noviembre de 2026 · **Facilitador:** Antonio José De Lavalle Ospino (Product Owner) · **Secretario:** Leonardo Augusto Mora Salazar (Scrum Master)
**Participantes:** Antonio José De Lavalle Ospino (PO), Diego Felipe Montoya Carpintero (Developer), Juan Diego Trujillo Montoya (Developer), Leonardo Augusto Mora Salazar (Scrum Master)
**Metodología:** Retrospectiva Estrella de Mar (Starfish), ampliando el Start/Stop/Continue del acta de cierre del 27-nov-2026.

> **Alcance de esta revisión.** Verificación documental del repositorio [`AJDeLavalle/App-Vinilos-movil`](https://github.com/AJDeLavalle/App-Vinilos-movil) en `main` (`d9b68fa`, 27-nov-2026), del release [`v3.0-sprint3`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v3.0-sprint3), de la wiki y del acta local `Acta_Cierre_Retrospectiva_Sprint3_Completa.docx`. No se re-ejecutaron pruebas: las cifras se reconcilian con los XML y logs publicados en la wiki.

---

## 1. Objetivo

Comparar la estimación del Sprint 3 con la ejecución real, valorar el comportamiento del equipo en la iteración de cierre y convertir los hallazgos en decisiones verificables para cerrar el proyecto. La revisión se hizo sobre la evidencia publicada (repositorio, release, wiki y actas), no sobre una nueva corrida de pruebas.

El Sprint 3 tuvo un objetivo distinto a los anteriores: no construir nuevas historias, sino **cerrar el MVP con evidencia verificable**. Las HU05, HU06 y HU08 ya estaban implementadas al inicio de la iteración; el trabajo real fue aceptarlas formalmente, ejecutar la regresión de las 8 HU, incorporar pruebas de reconocimiento y accesibilidad, medir desempeño, mitigar DEF-07 y publicar el APK final.

---

## 2. Estimación frente a ejecución real

| Tarea / HU | Descripción | SP planeados | SP reales | Evidencia de DoD | Estado |
|---|---|---:|---:|---|---|
| T22/T23 | Aceptación del listado de coleccionistas (HU05, CP-30…CP-32) | 2 | 2 | Issue #38, PR #63, `CollectorTest`, wiki | Done |
| T24 | Aceptación del detalle de coleccionista (HU06, CP-33…CP-36) | 2 | 2 | Issue #39, PR #63, `CollectorTest` | Done |
| T25/T26 | Aceptación de asociar tracks (HU08, CP-38…CP-43, DEF-04…DEF-06) | 2 | 2 | Issues #40 y #42, PR #66, PR #68, `AssociateTrackUiTest` | Done |
| T28 | Monkey, Monkey mejorado, Robo y 20 exploratorias | 3 | 3 | Issue #45, issues #94–#97, wiki | Done (17/20 OK; 3 DEF) |
| T29 | Accesibilidad: 48 dp, contraste, TalkBack, Scanner, ATF | 2 | 2 | Issue #47, issues #90–#93, PR #105, #113 y #118 | Done con 4 hallazgos abiertos |
| T30 | Desempeño final, APK final y documentación | 3 | 3 | Issue #48, issues #99–#101, release `v3.0-sprint3` | Done con limitación: solo emuladores |
| DEF-07 | Mitigación de imágenes Wikimedia 403 | 1 | 1 | Issue #83 cerrado, PR #103, `UserAgentInterceptorTest` | Done |
| **Compromiso** | **7 tareas** | **15** | **15** | Release `v3.0-sprint3` sobre `main` | **100 %** |
| **Adelanto** | — | 0 | 0 | — | — |
| **Total** | | **15** | **15** | 4 actas, wiki y APK | **100 %** |

**Lectura de la estimación.** El equipo cumplió los 15 SP comprometidos, pero **6 de esos 15 SP (T22–T26) corresponden a trabajo ya implementado en el Sprint 2**. El trabajo nuevo del Sprint 3 fue de **9 SP**: T28 (3), T29 (2), T30 (3) y DEF-07 (1). El 100 % es correcto, pero no equivale a 15 SP de capacidad nueva: la capacidad real de la iteración fue de 9 SP.

### 2.1. Conciliación de los puntos de historia

El proyecto arrastra tres lecturas distintas del mismo alcance. La retrospectiva las deja explícitas para que el cierre use una sola.

| Fuente | HU05 | HU06 | HU08 | Transversal | Total |
|---|---:|---:|---:|---:|---:|
| Backlog / borrador del acta | 2 | 3 | 5 | — | **10** |
| Plan del Sprint 3, tabla de ajustes | — | — | — | — | **15** (10 de HU + 5 de calidad) |
| Plan del Sprint 3, backlog de tareas | 2 | 2 | 2 | 9 | **15** |
| Trabajo nuevo real del Sprint 3 | 0 | 0 | 0 | 9 | **9** |

La tabla de ajustes del plan dice “HU05/06/08 = 10 SP → 15 SP de cierre y calidad”, pero el backlog de tareas asigna solo 6 SP a la aceptación de esas HU. **Las dos cifras del propio plan no cuadran.** La explicación más probable es que se mezclaron “SP de implementación” (10) con “SP de aceptación/cierre” (6). Para el cierre se adopta esta convención:

- **SP de implementación:** 10 (HU05 2 + HU06 3 + HU08 5), ya ejecutados en el Sprint 2.
- **SP de aceptación y cierre:** 6 (T22–T26), ejecutados en el Sprint 3.
- **SP transversales del Sprint 3:** 9 (T28, T29, T30 y DEF-07).
- **Capacidad nueva del Sprint 3:** 9 SP, no 15.

---

## 3. Gráfica de velocidad — Burndown Chart

El Sprint 3 arrancó con 9 SP pendientes, no con 15: las HU05, HU06 y HU08 se cerraron el 15-nov, al final del Sprint 2. La línea real se mantuvo en 9 hasta el 25-nov y cayó a 5 el 26-nov y a 0 el 27-nov.

```mermaid
xychart-beta
    title "Burndown Chart - Sprint 3 (Oozma Kappa)"
    x-axis ["17/11", "18/11", "19/11", "20/11", "21/11", "22/11", "23/11", "24/11", "25/11", "26/11", "27/11"]
    y-axis "Story Points pendientes" 0 --> 15
    line [15, 13.5, 12, 10.5, 9, 7.5, 6, 4.5, 3, 1.5, 0]
    line [9, 9, 9, 9, 9, 9, 9, 9, 9, 5, 0]
```

*Primera línea: ideal (15 → 0). Segunda línea: real.*

| Fecha | Ideal | Real | Registro |
|---|---:|---:|---|
| 17-nov | 15,0 | 9 | Planning; HU05, HU06 y HU08 ya cerradas el 15-nov |
| 18-nov | 13,5 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 19-nov | 12,0 | 9 | Trabajo en curso |
| 20-nov | 10,5 | 9 | Trabajo en curso |
| 21-nov | 9,0 | 9 | Trabajo en curso |
| 22-nov | 7,5 | 9 | Trabajo en curso |
| 23-nov | 6,0 | 9 | Trabajo en curso |
| 24-nov | 4,5 | 9 | Trabajo en curso |
| 25-nov | 3,0 | 9 | Trabajo en curso (Robo y accesibilidad) |
| 26-nov | 1,5 | 5 | DEF-07 (#83, 1 SP) y T28 (#45, 3 SP) cerrados |
| 27-nov | 0,0 | 0 | T29 (#47, 2 SP) y T30 (#48, 3 SP) cerrados; release `v3.0-sprint3` |

**Lectura del burndown.** El sprint arrancó “adelantado” por trabajo del Sprint 2 y el resto se concentró en las últimas 48 horas. La línea real no se actualizó día a día: la tabla se reconstruyó con las fechas de cierre de los issues. Es el mismo patrón que la retrospectiva del Sprint 2 pidió evitar (acuerdo A1).

**Velocidad:**

```mermaid
xychart-beta
    title "Velocidad por sprint (Oozma Kappa)"
    x-axis ["Sprint 1", "Sprint 2", "Sprint 3"]
    y-axis "Story Points" 0 --> 20
    bar "Terminados" [6, 20, 15]
    line "Comprometidos" [6, 10, 15]
```

*Barras: SP terminados. Línea: SP comprometidos. Sprint 1 según la Retrospectiva del Sprint 1; Sprint 2 según la Retrospectiva del Sprint 2; Sprint 3 según la tabla de la sección 2.*

**Lectura de la velocidad.** El compromiso formal creció 6 → 10 → 15 SP. El trabajo terminado fue 6 → 20 → 15 SP, pero esas cifras no son comparables: los 20 del Sprint 2 incluyen 10 SP adelantados del Sprint 3, y los 15 del Sprint 3 incluyen 6 SP que ya se habían contado en el Sprint 2. Sin doble conteo, el trabajo nuevo del Sprint 3 es **9 SP**. El pico de 20 SP del Sprint 2 no es una capacidad repetible (fue un adelanto); la referencia estable para planear es **9–10 SP de trabajo nuevo comprometido**, no 15.

---

## 4. Retrospectiva Estrella de Mar

| Categoría | Valoración del grupo | Decisión derivada |
|---|---|---|
| **Seguir haciendo** | Evidencia verificable por prueba: 43 casos CP documentados, XML de JUnit, logs de Monkey, capturas paso a paso de Robo y videos de las 20 exploratorias. Regresión en API 22, 29 y 37. Pruebas de reconocimiento (Monkey 3×5.000 eventos, Monkey mejorado 8/8 pantallas, Robo en 2 dispositivos, 20 exploratorias). Rotación de facilitación: 4 actas con 4 facilitadores distintos. Corrección de DEF-07 con `User-Agent` y evidencia antes/después. | Mantener la matriz de tres APIs, las pruebas de reconocimiento y la rotación de facilitación. |
| **Dejar de hacer** | Publicar cifras sin reconciliar: 77/105 incluyen los tests de plantilla y “43 base” cuenta casos CP, no métodos `@Test`. Integrar PRs sin revisión formal: 0 reviews en los PR del Sprint 3 y merges del mismo autor. Reconstruir el burndown al final. Cerrar la iteración con 7 issues abiertos sin triage formal. Posponer documentación y evidencias (lo registra el acta de cierre). | Toda cifra publicada debe salir de un conteo reproducible; todo PR debe tener aprobación registrada; el burndown se actualiza a diario; los issues abiertos se triagean antes del cierre. |
| **Empezar a hacer** | Integración continua en GitHub Actions con unitarias y Lint en cada PR. Branch protection con al menos 1 aprobación. Regla “la regresión se ejecuta sobre el commit candidato final”. Burndown diario real. Plantilla de issue con commit, API/dispositivo, fecha y enlace a la evidencia. | Adoptar CI, branch protection y la regla del commit candidato en el próximo proyecto. |
| **Hacer más** | Integrar cada HU apenas cumpla la DoD, no al final. Accesibilidad y exploratorias desde la primera semana. Re-ejecutar la regresión después de cambios de semántica (ATF). Revisión cruzada de PRs entre los cuatro integrantes. | Cada HU se integra al cumplir la DoD; la accesibilidad entra desde el inicio; la regresión se repite tras cambios de accesibilidad. |
| **Hacer menos** | Concentrar 12 PRs en las últimas 48 horas (26 y 27-nov). Medir desempeño solo al cierre. Depender únicamente de emuladores para la aceptación final. | Distribuir la integración durante el sprint; medir desempeño en dos cortes; buscar al menos un dispositivo físico para la aceptación. |

**Contexto de la Estrella de Mar.** El acta de cierre del 27-nov ya registró tres decisiones: *continuar* con GitHub Issues, PR y pruebas automatizadas; *dejar de hacer* el hábito de posponer documentación y evidencias; y *comenzar a hacer* la consolidación semanal de evidencias y las regresiones previas a cada release. Esta retrospectiva mantiene esas tres decisiones y las amplía a las cinco categorías.

---

## 5. Seguimiento de acuerdos del Sprint 2

| Acuerdo | Resultado en Sprint 3 | Conclusión |
|---|---|---|
| A1. Registrar SP pendientes por día y publicar el burndown | **No cumplido.** La tabla se reconstruyó con las fechas de cierre de los issues; no hubo cortes diarios. | Acción C4. |
| A2. Renegociar por escrito cualquier expansión de alcance | **Parcial.** El plan del Sprint 3 tiene una tabla de ajustes frente a Inception, pero no se encontró un acta específica que renegocie los 10 SP del backlog a 15 SP. | Acción C5. |
| A3. Checklist obligatorio de revisión de PR | **No cumplido formalmente.** Los PR del Sprint 3 no tienen reviews registrados en GitHub; los merges los hizo el mismo autor o un compañero sin aprobación trazable. | Acción C2. |
| A4. Pruebas exploratorias y accesibilidad desde el inicio | **No cumplido.** T28 y T29 se ejecutaron el 26 y 27-nov, al final del sprint. | Acción C6. |
| A5. Mitigar o cerrar DEF-07 y escalarlo al backend | **Cumplido.** Issue #83 cerrado el 26-nov con el `User-Agent` propio (PR #103). | Mantener. |
| A6. Publicar la retrospectiva y la planeación, arreglar enlaces del wiki | **Parcial.** La planeación está publicada; la retrospectiva del Sprint 3 sigue marcada como “pendiente” en Home. | Acción C1. |
| A7. Rotar la facilitación de las reuniones | **Cumplido.** Actas con Leonardo (17-nov), Diego (20-nov), Juan (24-nov) y Antonio (26-nov). | Mantener. |

**Balance:** de 7 acuerdos, 2 se cumplieron (A5 y A7), 2 quedaron parciales (A2 y A6) y 3 no se cumplieron (A1, A3 y A4). El equipo corrigió el defecto heredado y mejoró la facilitación, pero repitió dos patrones del Sprint 2: integración al final y burndown reconstruido.

---

## 6. Decisiones y plan de acción

### 6.1. Decisiones de la retrospectiva

| ID | Decisión |
|---|---|
| D1 | **Aceptar el incremento.** Las 8 HU del MVP están implementadas, el release `v3.0-sprint3` está publicado sobre `main` con APK y la evidencia de pruebas está en la wiki. |
| D2 | **Aceptar los 7 issues abiertos como limitaciones conocidas.** #108, #109, #110 y #111 (accesibilidad/TalkBack) y #114, #115 y #116 (exploratorias) no son bloqueantes para el MVP. Se etiquetan `post-mvp` y se documentan en el release y el README. |
| D3 | **Adoptar las cifras verificables.** 104 pruebas unitarias propias y 76 E2E propias (42 base + 34 nuevas). Las cifras 105/77 solo se usan si se aclara que incluyen los tests de plantilla. |
| D4 | **Cerrar formalmente el proyecto.** Cerrar los milestones Sprint 1, 2 y 3, limpiar ramas mergeadas y publicar la retrospectiva. |
| D5 | **Publicar esta retrospectiva como archivo markdown** y, si el equipo lo aprueba, replicarla en la wiki y enlazarla desde Home y README. |

### 6.2. Plan de acción de cierre

| ID | Acción | Responsable | Indicador | Fecha |
|---|---|---|---|---|
| C1 | Publicar la retrospectiva y enlazarla desde Home y README | LM | Archivo entregado y enlace activo | 27-nov |
| C2 | Activar branch protection con 1 aprobación obligatoria | AJ | 0 self-merges en el próximo ciclo | Post-cierre |
| C3 | Configurar CI con unitarias y Lint en cada PR | JT | Workflow verde en cada PR | Post-cierre |
| C4 | Registrar el burndown con un corte diario | LM | Gráfica con 1 corte por día | Próximo proyecto |
| C5 | Reconciliar los SP (10/15/6/9) y las cifras 104/76 en README, wiki y release | AJ / JT | Una sola tabla de cifras | 28-nov |
| C6 | Re-ejecutar la regresión sobre el commit candidato final (HEAD `d9b68fa`) | JT | 76/76 en API 37, o 77/77 si se cuenta el test de plantilla | 28-nov |
| C7 | Triage de los 7 issues abiertos y etiqueta `post-mvp` | AJ / DM | 7 issues etiquetados y decisión escrita | 28-nov |
| C8 | Cerrar los milestones Sprint 1, 2 y 3 y limpiar ramas mergeadas | AJ / DM | 3 milestones cerrados; ≤ 5 ramas activas | 28-nov |

---

## 7. Conclusión

El Sprint 3 cumplió el 100 % de los 15 SP comprometidos y cerró el MVP con las 8 historias, el release `v3.0-sprint3` y evidencia de pruebas, accesibilidad y desempeño. La calidad de la evidencia mejoró: hay XML de JUnit, logs de Monkey, capturas de Robo, videos de exploratorias y un reporte de perfilamiento con tres rondas por dispositivo.

Pero el cierre deja cuatro lecciones que el equipo debe llevarse:

1. **El compromiso de 15 SP incluyó 6 SP ya ejecutados.** La capacidad nueva real fue de 9 SP. La velocidad honesta del equipo es 9–10 SP por sprint, no 15.
2. **La integración volvió a concentrarse al final.** Doce PRs entraron el 26 y 27-nov, y el burndown se reconstruyó después. Los acuerdos A1 y A4 del Sprint 2 no se cumplieron.
3. **La revisión de pares no quedó trazable.** No hay approvals en GitHub; el acuerdo A3 no se cumplió formalmente.
4. **Las cifras publicadas necesitan reconciliación.** 105/77 incluyen los tests de plantilla; las pruebas propias son 104/76. La regresión se ejecutó sobre `6326c89`, antes de los ajustes de accesibilidad #118/#119.

El proyecto se cierra con un MVP funcional, un APK instalable y una deuda conocida y acotada: 6 bugs y 1 mejora de accesibilidad, ninguno bloqueante. La recomendación para el siguiente proyecto es adoptar CI, branch protection, burndown diario y la regla de regresión sobre el commit candidato final.

**Participantes:** Antonio José De Lavalle Ospino, Diego Felipe Montoya Carpintero, Juan Diego Trujillo Montoya, Leonardo Augusto Mora Salazar.

---

## Anexo A — Matriz de cumplimiento de la DoD

| Criterio de la DoD | Veredicto | Evidencia |
|---|---|---|
| Criterios de aceptación HU01–HU08 | **Cumplido** | 8 HU implementadas; CP-01 a CP-43 mapeados en README y wiki |
| PR aprobado por otro integrante | **No cumplido formalmente** | 0 reviews en los PR del Sprint 3; merges del mismo autor o sin aprobación registrada |
| 77 E2E + 105 unitarias en API 22, 29 y 37 | **Cumplido con salvedades** | 76/77 y 76/77 (1 omitida: canario ATF) y 77/77; las cifras incluyen los tests de plantilla (ver Anexo B) |
| Regresión sobre el código final | **Parcial** | Corrida sobre `6326c89`; después cambiaron #118/#119 (semántica de accesibilidad) |
| Lint 0 | **Cumplido** | Reporte enlazado en la wiki; no re-ejecutado en esta revisión |
| Defectos registrados como issues | **Cumplido** | DEF-08 a DEF-13 abiertos y etiquetados |
| Wiki actualizada | **Parcial** | La retrospectiva del Sprint 3 sigue “pendiente” en Home |
| APK release etiquetado sobre `main` | **Cumplido** | `v3.0-sprint3` con `vinilos-v3.0-sprint3.apk` (1,69 MB) |
| Cuatro actas del sprint | **Cumplido** | 17, 20, 24 y 26-nov, con 4 facilitadores distintos |
| Perfilamiento final de las 8 HU | **Cumplido con limitación** | Solo emuladores (API 22, 29 y 37); sin teléfonos físicos propios |
| T40 “perfilamiento en teléfonos físicos” | **Inconsistencia de trazabilidad** | El issue #99 dice “teléfonos físicos”, pero el reporte evidencia solo emuladores |

---

## Anexo B — Trazabilidad de cifras y fechas

### B.1. Pruebas

| Concepto | Cifra publicada | Cifra verificada | Diferencia |
|---|---:|---:|---|
| Pruebas unitarias | 105 | **104 propias** + `ExampleUnitTest` = 105 | La cifra publicada incluye el test de plantilla |
| Pruebas E2E | 77 | **76 propias** (42 base + 34 nuevas) + `ExampleInstrumentedTest` = 77 | La cifra publicada incluye el test de plantilla |
| Casos CP base | 43 | **42 métodos** `@Test` base | “43” cuenta casos CP, no métodos; CP-07 es integración y CP-08/09 son manuales |
| Nuevas E2E del Sprint 3 | 34 | **34** (14 semántica + 10 ATF + 7 rutas + 3 `testTag`) | Coincide |

**Corrida publicada:** API 22 → 76/77 (1 omitida), API 29 → 76/77 (1 omitida), API 37 → 77/77. Si se excluye el test de plantilla, la lectura propia es **75/76, 75/76 y 76/76**. La prueba omitida es el canario de ATF, que solo aplica en API ≥ 34.

### B.2. Fechas y puntos

| Dato | Valor | Fuente |
|---|---|---|
| Periodo del sprint | 17–27 nov 2026 | Acta de cierre |
| Periodo en el plan y Home | 17–28 nov 2026 | Plan del Sprint 3 |
| Cierre del release | 27-nov-2026, 06:19 UTC | GitHub Releases |
| HEAD revisado | `d9b68fa`, 27-nov-2026 | GitHub API |
| SP del backlog | 10 (HU05 2 + HU06 3 + HU08 5) | Backlog / borrador del acta |
| SP del plan | 15 (6 de aceptación + 9 transversales) | Plan del Sprint 3 |
| SP de trabajo nuevo | 9 | Cálculo sobre el plan |

**Recomendación:** usar 17–27 nov como periodo oficial (coincide con el acta y el release) y corregir el plan y Home, que dicen 28-nov.

---

## Anexo C — Limitaciones conocidas y textos de cierre

### C.1. Issues abiertos

| Issue | Defecto | Etiquetas | Severidad | Decisión |
|---|---|---|---|---|
| #108 | TalkBack no anuncia el error al enviar Asociar track con duración inválida | `bug`, `accessibility`, `HU08` | Media/baja | Aceptar como limitación `post-mvp` |
| #109 | TalkBack solo anuncia el primer error de validación en Crear álbum y Asociar track | `bug`, `accessibility`, `HU07`, `HU08` | Media/baja | Aceptar como limitación `post-mvp` |
| #110 | Los selectores de Crear álbum se anuncian como “Edit box” | `bug`, `accessibility`, `HU07` | Baja | Aceptar como limitación `post-mvp` |
| #111 | Mejoras menores de lectura con TalkBack | `accessibility`, `enhancement` | Baja | Aceptar como mejora `post-mvp` |
| #114 | La app se cierra al abrir un artista con un tipo inválido en la ruta | `bug`, `HU04` | Baja | Aceptar como limitación `post-mvp` |
| #115 | Si la app se cierra justo después de Guardar, el álbum queda creado sin artista | `bug`, `HU07` | Media/baja | Aceptar como limitación `post-mvp` |
| #116 | El formulario Crear álbum se pierde si Android cierra la app en segundo plano | `bug`, `HU07` | Baja/media | Aceptar como limitación `post-mvp` |

**Criterio de aceptación:** ninguno impide el uso normal del MVP ni bloquea las 8 HU; los cuatro de accesibilidad afectan solo a TalkBack y los tres de exploratorias requieren condiciones extremas (ruta inválida, muerte del proceso, cierre inmediato tras Guardar).

### C.2. Texto sugerido para el release

> **Limitaciones conocidas (post-MVP).** El release cierra el MVP con 7 issues abiertos, ninguno bloqueante: #108, #109, #110 y #111 (accesibilidad/TalkBack) y #114, #115 y #116 (exploratorias). Se aceptan como deuda `post-mvp` y quedan documentados en el README y en la wiki.

### C.3. Texto sugerido para el comentario de triage

> Se acepta como limitación conocida del MVP. No bloquea las 8 HU ni el uso normal de la app. Se retira del milestone Sprint 3, se etiqueta `post-mvp` y se documenta en el release `v3.0-sprint3`. Decisión tomada en la retrospectiva del 27-nov-2026 (D2).

---

## Fuentes consultadas

- Repositorio: [`AJDeLavalle/App-Vinilos-movil`](https://github.com/AJDeLavalle/App-Vinilos-movil), `main` en `d9b68fa` (27-nov-2026).
- Release: [`v3.0-sprint3`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v3.0-sprint3).
- Plan del Sprint 3: [wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Sprint-No.-3-%E2%80%94-Iteraci%C3%B3n-No.-3-de-Desarrollo).
- Retrospectiva del Sprint 2: [wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Retrospectiva-del-Sprint-2-%E2%80%94-Iteraci%C3%B3n-No.-2).
- Resultados de Pruebas — Sprint 3: [wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Resultados-de-Pruebas-%E2%80%94-Sprint-3).
- Estrategia de Pruebas — Sprint 3: [wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Estrategia-de-Pruebas-%E2%80%94-Sprint-3).
- Reporte de Accesibilidad — Sprint 3: [wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Reporte-de-Accesibilidad-%E2%80%94-Sprint-3).
- Reporte de Perfilamiento — Sprint 3: [wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Reporte-de-Perfilamiento-%E2%80%94-Sprint-3).
- Acta de cierre y retrospectiva del Sprint 3: `Acta_Cierre_Retrospectiva_Sprint3_Completa.docx` (27-nov-2026).
