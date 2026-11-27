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
| UI / E2E automatizada | Flujos de las 8 HU, estados vacío, error y carga | Espresso y Compose UI Test (43 E2E base + 34 nuevas = 77; 105 unitarias) | JT, AJ, DM | Se ejecuta en los 3 emuladores (API 22, 29 y 37); no se ejecutó en teléfono físico (ver sección 4) |
| Reconocimiento aleatorio | Robustez ante eventos aleatorios (toques, gestos, rotación, teclas del sistema) | Monkey de Android (`adb shell monkey`) | JT | **Nueva** |
| Reconocimiento aleatorio dirigido | Que el Monkey pase por las 8 pantallas, también las que no alcanza solo | Monkey mejorado: `adb shell am start` + ráfagas de Monkey | JT | **Nueva** (técnica adicional) |
| Reconocimiento por exploración sistemática | Recorrido automático de todas las pantallas alcanzables | Firebase Test Lab, prueba Robo | JT | **Nueva** |
| Exploratoria asistida por agente | 20 casos guiados por la matriz de la sección 5.6 | Agente de IA que maneja el emulador por `adb`; APK debug y backend local | JT | **Nueva** |
| Accesibilidad | Etiquetas, tamaño de objetivos táctiles, contraste, lector de pantalla, escala de fuente | Accessibility Scanner, TalkBack, checklist | AJ | **Nueva** |
| Desempeño | Memoria, arranque, fluidez y CPU por HU | Android Studio Profiler y `docs/desempeno/perfilar-hu.sh` | LM | Se mide en dispositivos físicos |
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
| Fujitsu F01L | Android 8.1 (API 27) | Teléfono físico de Firebase Test Lab (Robo) |
| MediumPhone virtual | API 37 (Android 17) | Dispositivo virtual de Firebase Test Lab (Robo) |

El perfilamiento y la regresión E2E se hicieron en los 3 emuladores (sin teléfonos físicos propios), como en el Sprint 2. Los únicos teléfonos físicos usados fueron el Motorola Edge 40 (Accessibility Scanner) y el Fujitsu F01L de Firebase Test Lab (Robo). **Limitación:** la regresión E2E no se ejecutó en dispositivo físico, porque el equipo no tuvo teléfonos propios conectables en esta iteración; se cubrió con los emuladores de API 22, 29 y 37 (76/77 con 1 omitida, 76/77 con 1 omitida y 77/77). El detalle está en [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).

| Backend | Build | URL |
|---|---|---|
| BackVynils local en Docker | debug y `perfil` | `http://10.0.2.2:3000/` (emulador) |
| BackVynils en Heroku | release | `https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/` |

Los dispositivos físicos y Firebase Test Lab usan el APK release contra Heroku, porque no alcanzan el backend local del portátil.

## 5. Pruebas de reconocimiento

### 5.1 Aleatorias con Monkey

Script: [`docs/pruebas/sprint-3/monkey/monkey.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-3/monkey/monkey.sh). Por cada semilla limpia los datos de la app (`pm clear`) y corre:

```bash
adb shell monkey -p co.edu.uniandes.vinilos -s <semilla> --throttle 200 \
  --pct-touch 55 --pct-motion 20 --pct-nav 10 --pct-majornav 10 --pct-syskeys 0 --pct-rotation 5 \
  -v -v 5000
```

- **Corridas:** 3 semillas fijas (9401, 9402 y 9403) × 5.000 eventos.
- **Semilla registrada:** permite repetir exactamente la secuencia que produjo una falla.
- **Falla:** cualquier `CRASH` o `ANR`, detectado en la salida de Monkey y en logcat. Cada falla se reproduce con la misma semilla y se reporta como issue.
- **Teclas del sistema en 0 %:** con `--pct-syskeys` Monkey pulsa Inicio y sale de la app, y gasta la corrida fuera de ella.

### 5.2 Monkey mejorado (técnica adicional)

El Monkey se queda dando vueltas en las pantallas que alcanza y nunca llega a algunas: en nuestras corridas, ninguna semilla abrió **Crear álbum (HU07)**. El Monkey mejorado ([`monkey-mejorado.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-3/monkey/monkey-mejorado.sh)) abre a la fuerza cada una de las 8 pantallas y en cada una lanza una ráfaga de Monkey:

```bash
adb shell am start -n co.edu.uniandes.vinilos/.MainActivity --es start_route <ruta>
adb shell monkey -p co.edu.uniandes.vinilos -s <semilla> --throttle 200 ... -v -v 625
```

- Por semilla: 8 pantallas × 625 eventos = 5.000 eventos, igual que el Monkey normal.
- El extra `start_route` y el registro de pantallas visitadas (etiqueta `VinilosNav` en logcat) solo existen en el APK debug. En release no cambia nada.

### 5.3 Resultados (emulador API 29, Android 10)

Sin crashes ni ANR en las 6 corridas de 5.000 eventos. Pantallas visitadas por las 3 semillas:

| Pantalla | Monkey | Monkey mejorado |
|---|---|---|
| HU01 Catálogo de álbumes | 3/3 | 3/3 |
| HU02 Detalle de álbum | 3/3 | 3/3 |
| HU03 Listado de artistas | 3/3 | 3/3 |
| HU04 Detalle de artista | 3/3 | 3/3 |
| HU05 Listado de coleccionistas | 3/3 | 3/3 |
| HU06 Detalle de coleccionista | 3/3 | 3/3 |
| HU07 Crear álbum | **0/3** | 3/3 |
| HU08 Asociar track | 3/3 | 3/3 |
| **Total** | **7/8** | **8/8** |

Detalle por semilla y por pantalla, con la salida completa de Monkey y el logcat de cada corrida: [Resultados de Monkey — Sprint 3](./Resultados-de-Monkey-%E2%80%94-Sprint-3).

### 5.4 Cómo validarlo

1. **Ver los videos** (semilla 9401, corridas cortas con los toques visibles):
   - [Monkey normal, 600 eventos](https://github.com/user-attachments/assets/18af27f1-46ad-4d6a-947f-e729545c2c60): recorre la app y nunca entra a Crear álbum.
   - [Monkey mejorado, 75 eventos por pantalla](https://github.com/user-attachments/assets/9591f552-e0af-4ffd-a9e3-449dccc7d90f): salta a cada una de las 8 pantallas, incluida Crear álbum.
2. **Revisar los resultados:** la tabla de la sección 5.3 y la página [Resultados de Monkey — Sprint 3](./Resultados-de-Monkey-%E2%80%94-Sprint-3).
3. **Repetirlo** en macOS, Linux o Windows (desde Git Bash o WSL; en PowerShell no corren), con un emulador encendido y el backend local en `localhost:3000`:

   ```bash
   ./gradlew installDebug
   EVENTOS=600 SEMILLAS=9401 docs/pruebas/sprint-3/monkey/monkey.sh
   EVENTOS_POR_PANTALLA=75 SEMILLAS=9401 docs/pruebas/sprint-3/monkey/monkey-mejorado.sh
   ```
   Con la misma semilla se repite la misma secuencia de eventos. Cada script imprime `RESULTADO: OK` o `FALLA` y las pantallas visitadas. Detalle en el [README de Monkey](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-3/monkey/README.md).

### 5.5 Exploración sistemática con Firebase Test Lab (Robo)

- **Prueba Robo** sobre el APK release, que recorre la interfaz de forma sistemática y registra capturas, video y el mapa de pantallas visitadas.
- **Dispositivos:** 1 físico y 1 virtual del catálogo de Test Lab, uno con la API más baja disponible y otro con la más reciente.
- **Guion de Robo:** se graba un guion para llenar los formularios de HU07 y HU08 con datos válidos, porque Robo no inventa datos que pasen las validaciones.
- **Criterio de éxito:** sin crashes y con las 8 pantallas principales visitadas. Las pantallas no alcanzadas se cubren con la exploración manual.
- **Resultados:** 3 corridas (sin guion, con datos y con guion) en un teléfono físico con Android 8.1 y un virtual con Android 17, sin crashes de la app: [Resultados de Robo — Sprint 3](./Resultados-de-Robo-%E2%80%94-Sprint-3).

### 5.6 Exploración asistida por agente (20 casos)

Una matriz de 20 casos que combina las 8 HU con situaciones que las pruebas automatizadas no cubren:
- Pérdida y recuperación de la red a mitad de un flujo.
- Rotación del dispositivo con un formulario lleno.
- Salir y volver a la app (proceso en segundo plano).
- Datos extremos: nombres largos, caracteres especiales, listas grandes.
- Doble toque en botones de navegación y de guardar.

Cada caso registra precondición, pasos, resultado esperado, resultado obtenido y evidencia.
- **Ejecución:** un agente de IA diseñó y ejecutó los 20 casos manejando el emulador por `adb` como lo haría una persona, con video de cada caso. Resultados y fallos: [Pruebas Exploratorias — Sprint 3](./Pruebas-Exploratorias-%E2%80%94-Sprint-3).

## 6. Revisión de accesibilidad

| Verificación | Cómo | Criterio |
|---|---|---|
| Escaneo automático | Accessibility Scanner sobre las 8 pantallas principales en un dispositivo físico | Cada sugerencia queda corregida o justificada |
| Etiquetas | Revisión de `contentDescription` y semántica de Compose en imágenes e íconos | Todo elemento interactivo o informativo tiene etiqueta; las imágenes decorativas no |
| Objetivos táctiles | Accessibility Scanner y revisión de código | Mínimo 48 × 48 dp |
| Contraste | Accessibility Scanner | 4,5:1 para texto normal y 3:1 para texto grande |
| Lector de pantalla | Recorrido de las 8 HU con TalkBack | Cada flujo se completa sin ver la pantalla; el orden de lectura es lógico; resultados en [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) |
| Escala de fuente | Tamaño de fuente del sistema al máximo | Sin textos cortados ni superpuestos |
| Chequeos automáticos | ATF activado en las pruebas E2E y en una suite que recorre las 8 pantallas en todos sus estados (API ≥ 34) | Ningún resultado de severidad error; resultados en [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3) |

Resultados: [Accessibility Scanner — Sprint 3](./Accessibility-Scanner-%E2%80%94-Sprint-3) (antes y después, con capturas), [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) y [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3).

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

### 9.2 Distribución del esfuerzo por actividad y por integrante (horas)

| Actividad | JT | AJ | DM | LM | Total | % |
|---|---:|---:|---:|---:|---:|---:|
| Aceptación E2E de HU05, HU06 y HU08 | 2 | 2 | 2 | — | 6 | 14 % |
| Regresión E2E (3 emuladores) | 1 | 1 | 1 | 1 | 4 | 10 % |
| Reconocimiento aleatorio (Monkey) | 2 | — | — | — | 2 | 5 % |
| Exploración sistemática (Robo) | 2 | — | — | — | 2 | 5 % |
| Exploración asistida por agente (20 casos; emulador API 29, responsable JT) | 4 | — | 2 | — | 6 | 14 % |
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
  - 100 % de las pruebas unitarias y de UI pasan en los emuladores de API 22, 29 y 37 (el dispositivo físico no se usó en la regresión E2E; ver la limitación de la sección 4).
  - Monkey y Robo terminan sin crashes ni ANR, o cada falla tiene un issue.
  - Los 20 casos exploratorios están ejecutados y documentados.
  - El Accessibility Scanner no tiene sugerencias sin corregir ni justificar en las 8 pantallas.
  - El perfilamiento de las 8 HU en 3 dispositivos físicos está publicado.
  - No hay defectos bloqueantes ni altos abiertos.

## 11. Reporte de defectos y resultados

- Cada defecto es un issue con la etiqueta `bug`, la HU afectada y la prueba que lo encontró (E2E, Monkey, Robo, exploratoria, accesibilidad o desempeño). La numeración continúa desde DEF-08.
- Los resultados (reportes JUnit, registros de Monkey, informe de Robo, matriz exploratoria, TalkBack y capturas del Accessibility Scanner) se publican en esta wiki y se resumen en [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).
