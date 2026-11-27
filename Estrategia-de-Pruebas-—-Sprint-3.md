> **Estado:** Sprint 3 (iteración 3), del 17 al 28 de noviembre de 2026 (cierre oficial de la entrega). Extiende la [estrategia del Sprint 2](Estrategia-de-Pruebas-—-Sprint-2) con pruebas de reconocimiento (aleatorias y de exploración sistemática), revisión de accesibilidad y perfilamiento en emuladores. Agrega el presupuesto y la distribución del esfuerzo de pruebas (sección 9).

## 1. Objetivo y alcance

**Objetivo:** cerrar el MVP con evidencia de que las 8 historias de usuario cumplen sus criterios de aceptación, de que los cambios del sprint no rompen lo existente y de que la app es accesible y tiene un desempeño aceptable (medido en emuladores; ver la limitación de la sección 4).

| Alcance | Historias | Qué se prueba en este sprint |
|---|---|---|
| Aceptación formal del Sprint 3 | HU05 listado de coleccionistas, HU06 detalle de coleccionista, HU08 asociar tracks | Casos CP-30 a CP-43 y regresión de DEF-04 a DEF-06 |
| Regresión de los sprints 1 y 2 | HU01, HU02, HU03, HU04, HU07 | Casos CP-01 a CP-29 y CP-37 |
| Transversal a las 8 HU | HU01 a HU08 | Reconocimiento, accesibilidad y desempeño |

Las HU05, HU06 y HU08 se implementaron en el Sprint 2. En este sprint solo se verifica su Definición de Done y se corrige lo que encuentren las pruebas nuevas.

## 2. Niveles y tipos de prueba

| Tipo | Qué cubre | Herramienta | Responsable | Novedad del sprint |
|---|---|---|---|---|
| Unitaria e integración HTTP | ViewModels, validaciones, caché y contrato REST | JUnit, coroutines-test, MockWebServer | Quien abre el PR | Se mantiene |
| UI / E2E automatizada | Flujos de las 8 HU, estados vacío, error y carga | Espresso y Compose UI Test (43 E2E base + 34 nuevas = 77; 105 unitarias) | JT, AJ, DM | Se ejecuta en los 3 emuladores (API 22, 29 y 37); no se ejecutó en teléfono físico (ver sección 4) |
| Reconocimiento aleatorio | Robustez ante eventos aleatorios (toques, gestos, rotación, teclas del sistema) | Monkey de Android (`adb shell monkey`) | JT | **Nueva** |
| Reconocimiento aleatorio dirigido | Que el Monkey pase por las 8 pantallas, también las que no alcanza solo | Monkey mejorado: `adb shell am start` + ráfagas de Monkey | JT | **Nueva** (técnica adicional) |
| Reconocimiento por exploración sistemática | Recorrido automático de todas las pantallas alcanzables | Firebase Test Lab, prueba Robo | JT | **Nueva** |
| Exploratoria asistida por agente | 20 casos guiados por la matriz de la sección 5 | Agente de IA que maneja el emulador por `adb`; APK debug y backend local | JT | **Nueva** |
| Accesibilidad | Etiquetas, tamaño de objetivos táctiles, contraste, lector de pantalla, escala de fuente | Accessibility Scanner, TalkBack, checklist | AJ | **Nueva** |
| Desempeño | Memoria, arranque, fluidez y CPU por HU | `docs/desempeno/perfilar-hu.sh` y trazas de Perfetto | LM | Se mide en los 3 emuladores, con un corte final antes/después; no se midió en teléfono físico (ver sección 4) |
| Análisis estático | Defectos de calidad y compatibilidad con API 22 | Android Lint (`checkAllWarnings`, `abortOnError`) | Quien abre el PR | Se mantiene |

## 3. Pruebas E2E automatizadas

El inventario completo de los 43 casos (CP-01 a CP-43) está en la [estrategia del Sprint 2, sección 3](Estrategia-de-Pruebas-—-Sprint-2#3-pruebas-e2e-automatizadas-por-historia). En este sprint la regresión final suma 34 pruebas nuevas (accesibilidad, apertura directa de pantallas para Monkey e ids para herramientas de exploración): 43 E2E base + 34 nuevas = 77 E2E, además de 105 unitarias. Resultados en [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3). Los casos base se usan así:

| HU | Archivo | Casos | Uso en el Sprint 3 |
|---|---|---|---|
| HU05, HU06 | `CollectorTest` | CP-30 a CP-36 | Aceptación formal |
| HU08 | `AssociateTrackUiTest` | CP-38 a CP-43 | Aceptación formal y regresión de DEF-04 a DEF-06 |
| HU01 a HU04, HU07 | `AlbumCatalogTest`, `AlbumDetailNavigationTest`, `ArtistListTest`, `ArtistDetailTest`, `CreateAlbumTest` | CP-01 a CP-29, CP-37 | Regresión |

Si una corrección del sprint (por ejemplo, la mitigación de DEF-07 o un ajuste de accesibilidad) cambia una pantalla, se agrega o actualiza el caso correspondiente en el mismo PR.

## 4. Ambientes

| Ambiente | API / Android | Uso |
|---|---|---|
| Emulador Pixel 2 | API 22 (Android 5.1.1) | Versión mínima: regresión E2E |
| Emulador Pixel 4 | API 29 (Android 10) | Regresión E2E, Monkey y exploratorias (Monkey se ejecutó aquí en lugar de en API 37) |
| Emulador Medium Phone | API 37 (Android 17) | Versión objetivo: regresión E2E |
| Motorola Edge 40 | Android 15 | Teléfono físico del Accessibility Scanner ([Accessibility Scanner — Sprint 3](./Accessibility-Scanner-%E2%80%94-Sprint-3)) |
| POCO X7 Pro | Android 16 | Segundo teléfono físico del Accessibility Scanner (Antonio) |
| Fujitsu F01L | Android 8.1 (API 27) | Teléfono físico de Firebase Test Lab (Robo) |
| MediumPhone virtual | API 37 (Android 17) | Dispositivo virtual de Firebase Test Lab (Robo) |

El perfilamiento y la regresión E2E se hicieron en los 3 emuladores (sin teléfonos físicos propios), como en el Sprint 2. Los únicos teléfonos físicos usados fueron el Motorola Edge 40 y el POCO X7 Pro (Accessibility Scanner) y el Fujitsu F01L de Firebase Test Lab (Robo). **Limitación:** la regresión E2E no se ejecutó en dispositivo físico, porque el equipo no tuvo teléfonos propios conectables en esta iteración; se cubrió con los emuladores de API 22, 29 y 37 (76/77 con 1 omitida, 76/77 con 1 omitida y 77/77). El detalle está en [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).

| Backend | Build | URL |
|---|---|---|
| BackVynils local en Docker | debug y `perfil` | `http://10.0.2.2:3000/` (emulador) |
| BackVynils en Heroku | release | `https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/` |

Los dispositivos físicos y Firebase Test Lab usan el APK release contra Heroku, porque no alcanzan el backend local del portátil.

## 5. Pruebas de reconocimiento

| Técnica | Qué hace | Cómo se ejecuta | Criterio de éxito | Resultados |
|---|---|---|---|---|
| **Aleatoria: Monkey** | Eventos al azar (toques, gestos, navegación, rotación) sobre toda la app | [`monkey.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-3/monkey/monkey.sh): 3 semillas fijas (9401, 9402 y 9403) × 5.000 eventos, tras `pm clear`; teclas del sistema en 0 % para no salir de la app | Sin `CRASH` ni `ANR` (salida de Monkey y logcat); cada falla se repite con su semilla y va a un issue | [Resultados de Monkey](./Resultados-de-Monkey-%E2%80%94-Sprint-3) |
| **Aleatoria dirigida: Monkey mejorado** (técnica adicional) | Monkey se queda en las pantallas que alcanza; este abre a la fuerza cada una de las 8 pantallas y lanza ahí una ráfaga | [`monkey-mejorado.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-3/monkey/monkey-mejorado.sh): `am start --es start_route <ruta>` + 625 eventos por pantalla (8 × 625 = 5.000 por semilla); solo APK debug | Igual que Monkey, y visitar las 8 pantallas | [Resultados de Monkey](./Resultados-de-Monkey-%E2%80%94-Sprint-3) |
| **Exploración sistemática: Robo** (Firebase Test Lab) | Recorre la interfaz de forma metódica y registra capturas, video y pantallas visitadas | APK release en 1 dispositivo físico y 1 virtual de Test Lab (API más baja y más reciente); un guion llena los formularios de HU07 y HU08 con datos válidos | Sin crashes y con las 8 pantallas visitadas | [Resultados de Robo](./Resultados-de-Robo-%E2%80%94-Sprint-3) |
| **Exploración asistida por agente** (20 casos) | Situaciones que las pruebas automatizadas no cubren: pérdida de red, rotación con formulario lleno, segundo plano, datos extremos, doble toque | Un agente de IA diseña y ejecuta cada caso manejando el emulador por `adb`, con video; cada caso registra precondición, pasos, resultado esperado y obtenido | Fallos reportados como issues | [Pruebas Exploratorias](./Pruebas-Exploratorias-%E2%80%94-Sprint-3) |

## 6. Revisión de accesibilidad

| Verificación | Cómo | Criterio |
|---|---|---|
| Escaneo automático | Accessibility Scanner sobre las 8 pantallas principales en un dispositivo físico | Cada sugerencia queda corregida o justificada |
| Etiquetas | Revisión de `contentDescription` y semántica de Compose en imágenes e íconos | Todo elemento interactivo o informativo tiene etiqueta; las imágenes decorativas no |
| Objetivos táctiles | Accessibility Scanner y revisión de código | Mínimo 48 × 48 dp |
| Contraste | Accessibility Scanner y prueba unitaria `ColorContrastTest` (paletas clara y oscura) | 4,5:1 para texto normal y 3:1 para texto grande |
| Lector de pantalla | Recorrido de las 8 HU con TalkBack | Cada flujo se completa sin ver la pantalla; el orden de lectura es lógico; resultados en [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) |
| Escala de fuente | Tamaño de fuente del sistema al máximo | Sin textos cortados ni superpuestos |
| Chequeos automáticos | ATF activado en las pruebas E2E y en una suite que recorre las 8 pantallas en todos sus estados (API ≥ 34) | Ningún resultado de severidad error; resultados en [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3) |

Resultados: [Accessibility Scanner — Sprint 3](./Accessibility-Scanner-%E2%80%94-Sprint-3) (antes y después, con capturas), [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) y [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3). Resumen y buenas prácticas aplicadas: [Reporte de Accesibilidad — Sprint 3](./Reporte-de-Accesibilidad-%E2%80%94-Sprint-3).

## 7. Análisis de desempeño

Se usa el mismo método del [Sprint 2, sección 6](Estrategia-de-Pruebas-—-Sprint-2#6-análisis-de-desempeño), con dos cambios:

- **Emuladores, sin teléfonos físicos (limitación):** se perfilan las 8 HU en los 3 emuladores de la sección 4 (API 22, 29 y 37), como en el Sprint 2. No hubo teléfonos propios conectables en esta iteración, así que la limitación del Sprint 2 sigue pendiente.
- **Un corte final con 3 rondas:** se compara el tag `v2.0-sprint2` (antes) con `develop` al iniciar la medición (después: 6326c89, 26-nov 21:42; no incluye #118 ni #119), con 3 rondas por versión (se reporta la mediana) y trazas de Perfetto en lugar de capturas del Android Studio Profiler. No hubo corte intermedio.

| Métrica | Fuente |
|---|---|
| Memoria: heap Java, heap nativo y PSS | `dumpsys meminfo` |
| Arranque en frío y en caliente (mediana de 5) | `am start -W` |
| Fotogramas con tirones | `dumpsys gfxinfo` |
| CPU de la app | `/proc/<pid>/stat` (las trazas de Perfetto se publican, pero no se analizaron) |

Resultados y datos crudos en el [Reporte de Perfilamiento — Sprint 3](./Reporte-de-Perfilamiento-%E2%80%94-Sprint-3).

## 8. Estrategia contra daños colaterales

| Medida | Cómo |
|---|---|
| Regresión completa en cada PR | Unitarias y 77 casos de UI (43 base + 34 nuevas) antes de integrar a `develop` |
| Varias versiones de Android | Regresión E2E en API 22, 29 y 37 (emuladores) antes del release; no se ejecutó en teléfono físico (sección 4) |
| Checklist de revisión de PR (acción A3 de la retrospectiva) | Compila, pruebas en verde, DoD cumplida, sin duplicados; aprobado por otro integrante |
| Lint sin advertencias | `abortOnError` rompe el build si aparece una advertencia nueva |
| Correcciones de accesibilidad con prueba | Todo cambio de UI por accesibilidad pasa por la regresión de la HU afectada |
| Integración con *squash and merge* | Un commit por PR, fácil de revertir |

## 9. Presupuesto y distribución del esfuerzo

### 9.1 Presupuesto

| Recurso | Costo | Observación |
|---|---|---|
| Horas del equipo | 42 h en total | Repartidas entre los 4 integrantes (sección 9.2) |
| Android Studio, Espresso, Monkey, Accessibility Scanner, TalkBack | $0 | Herramientas gratuitas |
| Firebase Test Lab | $0 | Plan gratuito (Spark), con cuota diaria limitada de pruebas en dispositivos físicos y virtuales |
| Dispositivos físicos | $0 | Teléfonos propios de los integrantes |
| Backend en Heroku | Hasta $12 USD/mes | Dyno Basic ($7/mes) y Postgres Essential-0 ($5/mes) |

**Costo total de las pruebas del sprint**

| Concepto | Tiempo | Costo (USD) | Cálculo |
|---|---:|---:|---|
| Esfuerzo del equipo en pruebas | 42 h | 1.050 | 42 h × USD 25/h (tarifa de referencia de un desarrollador semi-senior/senior en Colombia) |
| Backend en Heroku durante el sprint | — | 6 | USD 12/mes × medio mes (sprint del 17 al 28-nov) |
| Herramientas, Firebase Test Lab y dispositivos | — | 0 | Gratuitos |
| **Total** | **42 h** | **USD 1.056** | |

### 9.2 Distribución del esfuerzo por actividad y por integrante (horas)

| Actividad | JT | AJ | DM | LM | Total | % |
|---|---:|---:|---:|---:|---:|---:|
| Aceptación E2E de HU05, HU06 y HU08 | 2 | 2 | 2 | — | 6 | 14 % |
| Regresión E2E (3 emuladores) | 1 | 1 | 1 | 1 | 4 | 10 % |
| Reconocimiento aleatorio (Monkey) | 2 | — | — | — | 2 | 5 % |
| Exploración sistemática (Robo) | 2 | — | — | — | 2 | 5 % |
| Exploración asistida por agente (20 casos; emulador API 29, responsable JT) | 4 | — | 2 | — | 6 | 14 % |
| Accesibilidad (escaneo, TalkBack, correcciones) | — | 6 | — | — | 6 | 14 % |
| Perfilamiento en 3 emuladores (antes y después) | — | — | — | 6 | 6 | 14 % |
| Corrección y verificación de defectos (incluye DEF-07) | 1 | 1 | 3 | — | 5 | 12 % |
| Reporte de resultados y issues | 1 | 1 | 1 | 2 | 5 | 12 % |
| **Total** | **13** | **11** | **9** | **9** | **42** | **100 %** |

La distribución sigue las tareas asignadas en las actas del Sprint 3: T28 reconocimiento (JT), T29 accesibilidad (AJ), T30 desempeño final (LM) y DEF-07 (DM). Las horas reales se registran en cada issue y se comparan con este presupuesto en la retrospectiva del Sprint 3.

### 9.3 Cronograma

| Fecha | Hito |
|---|---|
| 23-nov | Aceptación de HU06 y HU08; mitigación de DEF-07 integrada |
| 24-nov | 12 de 20 casos exploratorios; checklist de accesibilidad ejecutado |
| 25-nov | Monkey y Robo ejecutados; correcciones de accesibilidad en PR |
| 26 y 27-nov | Regresión completa sobre `develop`; perfilamiento final (antes y después) |
| 27-nov | Release final etiquetado sobre `main` y resultados publicados |

## 10. Criterios de entrada y salida

- **Entrada:** la HU o el cambio está en un PR que compila, con las pruebas unitarias en verde y Lint sin advertencias.
- **Salida del sprint:**
  - 100 % de las pruebas unitarias y de UI pasan en los emuladores de API 22, 29 y 37 (el dispositivo físico no se usó en la regresión E2E; ver la limitación de la sección 4).
  - Monkey y Robo terminan sin crashes ni ANR, o cada falla tiene un issue.
  - Los 20 casos exploratorios están ejecutados y documentados.
  - El Accessibility Scanner no tiene sugerencias sin corregir ni justificar en las 8 pantallas.
  - El perfilamiento de las 8 HU en los 3 emuladores (API 22, 29 y 37), con un corte final antes/después, está publicado; no se hizo en teléfonos físicos (limitación de la sección 4).
  - No hay defectos bloqueantes ni altos abiertos.

## 11. Reporte de defectos y resultados

- Cada defecto es un issue con la etiqueta `bug`, la HU afectada y la prueba que lo encontró (E2E, Monkey, Robo, exploratoria, accesibilidad o desempeño). La numeración continúa desde DEF-08.
- Los resultados (reportes JUnit, registros de Monkey, informe de Robo, matriz exploratoria, TalkBack y capturas del Accessibility Scanner) se publican en esta wiki y se resumen en [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).
