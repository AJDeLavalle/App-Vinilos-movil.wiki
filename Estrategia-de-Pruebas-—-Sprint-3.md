# Estrategia de Pruebas — Sprint 3

> **Estado:** Sprint 3 (iteración 3), del 17 al 27 de noviembre de 2026. Extiende la [estrategia del Sprint 2](Estrategia-de-Pruebas-—-Sprint-2) con pruebas de reconocimiento (aleatorias y de exploración sistemática), revisión de accesibilidad y perfilamiento en dispositivos físicos. Agrega el presupuesto y la distribución del esfuerzo de pruebas (sección 9).

## 1. Objetivo y alcance

**Objetivo:** cerrar el MVP con evidencia de que las 8 historias de usuario cumplen sus criterios de aceptación, de que los cambios del sprint no rompen lo existente y de que la app es accesible y tiene un desempeño aceptable en teléfonos reales.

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
| UI / E2E automatizada | Flujos de las 8 HU, estados vacío, error y carga | Espresso y Compose UI Test (43 casos) | JT, AJ, DM | Se ejecuta en un dispositivo físico además de los emuladores |
| Reconocimiento aleatorio | Robustez ante eventos aleatorios (toques, gestos, rotación, teclas del sistema) | Monkey de Android (`adb shell monkey`) | JT | **Nueva** |
| Reconocimiento por exploración sistemática | Recorrido automático de todas las pantallas alcanzables | Firebase Test Lab, prueba Robo | JT | **Nueva** |
| Exploratoria manual | 20 casos guiados por la matriz de la sección 5.3 | APK release y backend real | JT | **Nueva** |
| Accesibilidad | Etiquetas, tamaño de objetivos táctiles, contraste, lector de pantalla, escala de fuente | Accessibility Scanner, TalkBack, checklist | AJ | **Nueva** |
| Desempeño | Memoria, arranque, fluidez y CPU por HU | Android Studio Profiler y `docs/desempeno/perfilar-hu.sh` | LM | Se mide en dispositivos físicos |
| Análisis estático | Defectos de calidad y compatibilidad con API 22 | Android Lint (`checkAllWarnings`, `abortOnError`) | Quien abre el PR | Se mantiene |

## 3. Pruebas E2E automatizadas

El inventario completo de los 43 casos (CP-01 a CP-43) está en la [estrategia del Sprint 2, sección 3](Estrategia-de-Pruebas-—-Sprint-2#3-pruebas-e2e-automatizadas-por-historia). En este sprint:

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
| Emulador Pixel 4 | API 29 (Android 10) | Regresión E2E |
| Emulador Medium Phone | API 37 (Android 17) | Versión objetivo: regresión E2E, Monkey |
| Dispositivo físico 1 | `<modelo / versión de Android>` | Perfilamiento, accesibilidad, regresión E2E |
| Dispositivo físico 2 | `<modelo / versión de Android>` | Perfilamiento, exploratorias |
| Dispositivo físico 3 | `<modelo / versión de Android>` | Perfilamiento |
| Firebase Test Lab | Dispositivos virtuales y físicos del catálogo | Exploración sistemática (Robo) |

| Backend | Build | URL |
|---|---|---|
| BackVynils local en Docker | debug y `perfil` | `http://10.0.2.2:3000/` (emulador) |
| BackVynils en Heroku | release | `https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/` |

Los dispositivos físicos y Firebase Test Lab usan el APK release contra Heroku, porque no alcanzan el backend local del portátil.

## 5. Pruebas de reconocimiento

### 5.1 Aleatorias con Monkey

```bash
adb shell monkey -p co.edu.uniandes.vinilos -s <semilla> --throttle 200 \
  --pct-touch 50 --pct-motion 20 --pct-nav 10 --pct-majornav 10 --pct-syskeys 5 --pct-rotation 5 \
  -v -v 5000 > docs/pruebas/sprint-3/monkey/monkey-<semilla>.txt
```

- **Corridas:** 3 semillas distintas × 5.000 eventos en el emulador API 37 y en un dispositivo físico.
- **Semilla registrada:** permite repetir exactamente la secuencia que produjo una falla.
- **Falla:** cualquier `CRASH` o `ANR` en el registro de Monkey. Cada falla se reproduce con la misma semilla y se reporta como issue.

### 5.2 Exploración sistemática con Firebase Test Lab (Robo)

- **Prueba Robo** sobre el APK release, que recorre la interfaz de forma sistemática y registra capturas, video y el mapa de pantallas visitadas.
- **Dispositivos:** 1 físico y 1 virtual del catálogo de Test Lab, uno con la API más baja disponible y otro con la más reciente.
- **Guion de Robo:** se graba un guion para llenar los formularios de HU07 y HU08 con datos válidos, porque Robo no inventa datos que pasen las validaciones.
- **Criterio de éxito:** sin crashes y con las 8 pantallas principales visitadas. Las pantallas no alcanzadas se cubren con la exploración manual.

### 5.3 Exploración manual (20 casos)

Una matriz de 20 casos que combina las 8 HU con situaciones que las pruebas automatizadas no cubren:
- Pérdida y recuperación de la red a mitad de un flujo.
- Rotación del dispositivo con un formulario lleno.
- Salir y volver a la app (proceso en segundo plano).
- Datos extremos: nombres largos, caracteres especiales, listas grandes.
- Doble toque en botones de navegación y de guardar.

Cada caso registra precondición, pasos, resultado esperado, resultado obtenido y evidencia.

## 6. Revisión de accesibilidad

| Verificación | Cómo | Criterio |
|---|---|---|
| Escaneo automático | Accessibility Scanner sobre las 8 pantallas principales en un dispositivo físico | Cada sugerencia queda corregida o justificada |
| Etiquetas | Revisión de `contentDescription` y semántica de Compose en imágenes e íconos | Todo elemento interactivo o informativo tiene etiqueta; las imágenes decorativas no |
| Objetivos táctiles | Accessibility Scanner y revisión de código | Mínimo 48 × 48 dp |
| Contraste | Accessibility Scanner | 4,5:1 para texto normal y 3:1 para texto grande |
| Lector de pantalla | Recorrido de las 8 HU con TalkBack | Cada flujo se completa sin ver la pantalla; el orden de lectura es lógico |
| Escala de fuente | Tamaño de fuente del sistema al máximo | Sin textos cortados ni superpuestos |

Los resultados y las capturas del Accessibility Scanner (antes y después de las correcciones) se publican en el reporte de accesibilidad de la wiki.

## 7. Análisis de desempeño

Se usa el mismo método del [Sprint 2, sección 6](Estrategia-de-Pruebas-—-Sprint-2#6-análisis-de-desempeño), con dos cambios:

- **Dispositivos físicos:** se perfilan las 8 HU en los 3 teléfonos de la sección 4. Esto corrige la limitación del Sprint 2, que solo usó emuladores.
- **Dos cortes:** uno intermedio (24-nov) y uno final sobre el APK que se entrega, para comparar antes y después de las correcciones del sprint.

| Métrica | Fuente |
|---|---|
| Memoria: heap Java, heap nativo y PSS | Android Studio Profiler y `dumpsys meminfo` |
| Arranque en frío y en caliente (mediana de 5) | `am start -W` |
| Fotogramas con tirones | `dumpsys gfxinfo` |
| CPU en reposo y en uso | Android Studio Profiler |

Resultados en el reporte de perfilamiento del Sprint 3 en la wiki y datos crudos en `docs/desempeno/sprint-3/`.

## 8. Estrategia contra daños colaterales

| Medida | Cómo |
|---|---|
| Regresión completa en cada PR | Unitarias y 43 casos de UI antes de integrar a `develop` |
| Varias versiones de Android | Regresión E2E en API 22, 29 y 37 y en un dispositivo físico antes del release |
| Checklist de revisión de PR (acción A3 de la retrospectiva) | Compila, pruebas en verde, DoD cumplida, sin duplicados; aprobado por otro integrante |
| Lint sin advertencias | `abortOnError` rompe el build si aparece una advertencia nueva |
| Correcciones de accesibilidad con prueba | Todo cambio de UI por accesibilidad pasa por la regresión de la HU afectada |
| Integración con *squash and merge* | Un commit por PR, fácil de revertir |

## 9. Presupuesto y distribución del esfuerzo

### 9.1 Presupuesto

| Recurso | Costo | Observación |
|---|---|---|
| Horas del equipo dedicadas a pruebas | 42 h (sección 9.2) | 28 % de la capacidad del sprint: 4 integrantes a media jornada (21 h por semana, la mitad de la jornada legal de 42 h en Colombia) durante 9 días hábiles, unas 151 h |
| Android Studio, Espresso, Monkey, Accessibility Scanner, TalkBack | $0 | Herramientas gratuitas |
| Firebase Test Lab | $0 | Plan gratuito (Spark), con cuota diaria limitada de pruebas en dispositivos físicos y virtuales |
| Dispositivos físicos | $0 | Teléfonos propios de los integrantes |
| Backend en Heroku | `<costo o $0>` | Ya desplegado para el release del Sprint 2 |

### 9.2 Distribución del esfuerzo por actividad y por integrante (horas)

| Actividad | JT | AJ | DM | LM | Total | % |
|---|---:|---:|---:|---:|---:|---:|
| Aceptación E2E de HU05, HU06 y HU08 | 2 | 2 | 2 | — | 6 | 14 % |
| Regresión E2E (3 emuladores + 1 físico) | 1 | 1 | 1 | 1 | 4 | 10 % |
| Reconocimiento aleatorio (Monkey) | 2 | — | — | — | 2 | 5 % |
| Exploración sistemática (Robo) | 2 | — | — | — | 2 | 5 % |
| Exploración manual (20 casos) | 4 | — | 2 | — | 6 | 14 % |
| Accesibilidad (escaneo, TalkBack, correcciones) | — | 6 | — | — | 6 | 14 % |
| Perfilamiento en 3 dispositivos físicos (2 cortes) | — | — | — | 6 | 6 | 14 % |
| Corrección y verificación de defectos (incluye DEF-07) | 1 | 1 | 3 | — | 5 | 12 % |
| Reporte de resultados y issues | 1 | 1 | 1 | 2 | 5 | 12 % |
| **Total** | **13** | **11** | **9** | **9** | **42** | **100 %** |

La distribución sigue las tareas asignadas en las actas del Sprint 3: T28 reconocimiento (JT), T29 accesibilidad (AJ), T30 desempeño final (LM) y DEF-07 (DM). Las horas reales se registran en cada issue y se comparan con este presupuesto en la retrospectiva del Sprint 3.

### 9.3 Cronograma

| Fecha | Hito |
|---|---|
| 23-nov | Aceptación de HU06 y HU08; mitigación de DEF-07 integrada |
| 24-nov | Primer corte de perfilamiento; 12 de 20 casos exploratorios; checklist de accesibilidad ejecutado |
| 25-nov | Monkey y Robo ejecutados; correcciones de accesibilidad en PR |
| 26-nov | Regresión completa sobre `develop`; corte final de perfilamiento |
| 27-nov | Release final etiquetado sobre `main` y resultados publicados |

## 10. Criterios de entrada y salida

- **Entrada:** la HU o el cambio está en un PR que compila, con las pruebas unitarias en verde y Lint sin advertencias.
- **Salida del sprint:**
  - 100 % de las pruebas unitarias y de UI pasan en API 22, 29 y 37 y en un dispositivo físico.
  - Monkey y Robo terminan sin crashes ni ANR, o cada falla tiene un issue.
  - Los 20 casos exploratorios están ejecutados y documentados.
  - El Accessibility Scanner no tiene sugerencias sin corregir ni justificar en las 8 pantallas.
  - El perfilamiento de las 8 HU en 3 dispositivos físicos está publicado.
  - No hay defectos bloqueantes ni altos abiertos.

## 11. Reporte de defectos y resultados

- Cada defecto es un issue con la etiqueta `bug`, la HU afectada y la prueba que lo encontró (E2E, Monkey, Robo, exploratoria, accesibilidad o desempeño). La numeración continúa desde DEF-08.
- Los resultados se publican en `docs/pruebas/sprint-3/` (reportes JUnit, registros de Monkey, informe de Robo, matriz exploratoria y capturas del Accessibility Scanner) y se resumen en la página del Sprint 3.
