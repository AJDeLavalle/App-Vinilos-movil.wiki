Perfilamiento final de las 8 historias de usuario (HU01 a HU08), antes y después de los cambios del Sprint 3: accesibilidad en las 8 pantallas, corrección de DEF-07 (imágenes de Wikimedia), barra inferior y `testTag` como `resource-id`.

**Conclusión:** el Sprint 3 no incluyó optimizaciones de desempeño, y la medición lo confirma: **no hay regresiones ni fugas de memoria.** Todas las diferencias de PSS, CPU y arranque caen dentro del ruido de 3 rondas en emulador, con el mismo criterio en Android 10 (API 29) y Android 17 (API 37): en ambos el "después" sale por encima en una ronda y por debajo en otra (tabla de abajo), y la pasada con trazas tampoco va en una sola dirección. La CPU de HU01 en API 37 sube en las 3 rondas, pero baja en la pasada con trazas: no es concluyente (sección 6). En Android 5.1 el heap de Java queda igual (±0,1 MB). Tras 5 vueltas la memoria se estabiliza en lugar de crecer, igual que antes. El arranque, en frío y en caliente, no tiene un cambio apreciable.

La única hipótesis con evidencia directa es la portada de Wikimedia (DEF-07): ahora se descarga y se decodifica, y antes quedaba el marcador de posición. Se comprobó con una captura y un `meminfo` en API 29 (sección 5). Con 3 rondas no alcanza para medir su costo en las medianas.

PSS, diferencia por ronda (después − antes, MB; rango de las 8 HU):

| | Ronda 1 | Ronda 2 | Ronda 3 | Pasada con trazas | Desv. estándar del "antes" |
|---|---|---|---|---|---|
| API 29 | +1,2 a +8,6 | −3,8 a +0,6 | +2,6 a +12,3 | −3,3 a +1,6 | 3,6 a 5,3 |
| API 37 | +2,7 a +7,2 | −5,6 a −0,6 | −4,5 a −0,3 | −5,0 a +3,8 | 1,5 a 2,2 |

Dos límites condicionan la lectura. Se usaron emuladores y no teléfonos físicos, como en el Sprint 2 y como dice la [Estrategia (sección 7)](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3#7-análisis-de-desempeño), con un solo corte final. Y el porcentaje de fotogramas con tirones en Android 10 quedó entre 57 % y 100 %, así que no se interpreta.

## 1. Qué se comparó

| Versión | Código | Qué incluye |
|---|---|---|
| **Antes** | Tag `v2.0-sprint2` (commit [`62df5d1`](https://github.com/AJDeLavalle/App-Vinilos-movil/commit/62df5d1)), fin del Sprint 2 | Las 8 HU con las optimizaciones del Sprint 2 (R8, caché acotada, un solo cliente HTTP, Coil configurado, corrutinas en paralelo) |
| **Después** | `develop` al iniciar la medición (commit [`6326c89`](https://github.com/AJDeLavalle/App-Vinilos-movil/commit/6326c89), 26-nov 21:42); no incluye #118 ni #119 | Lo anterior, más los cambios de abajo |

Lo que cambió en el código entre las dos versiones (`git diff --stat v2.0-sprint2 6326c89 -- app/src/main`: 19 archivos, +386 −149) y que podría afectar el desempeño:

| Cambio | PR | Qué podría tocar |
|---|---|---|
| `UserAgentInterceptor`: User-Agent propio para las imágenes de Wikimedia (DEF-07) | [#103](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/103) | Las portadas de Wikimedia pasan de 403 a descargarse y decodificarse: más bitmaps en memoria y más trabajo de CPU en las pantallas con imágenes |
| Accesibilidad en las 8 pantallas: semántica, encabezados (`heading()`), regiones vivas (`liveRegion`), descripciones | [#105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105) | Más nodos de semántica que Compose mantiene; las regiones vivas anuncian cambios de estado |
| `testTag` expuestos como `resource-id` | [#112](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/112) | Un `Modifier` de semántica en la raíz; costo despreciable |
| Barra inferior legible con la fuente al 200 % | [#113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113) | Cambia el diseño de la barra inferior |
| Pruebas de Monkey y chequeos con ATF | [#106](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/106), [#107](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/107) | Solo pruebas y dependencias de `androidTest`; no entran al APK |

Para los mismos dos APK se compiló `./gradlew assemblePerfil` (la tarea existe en ambas versiones).

## 2. Cómo se midió

Se usó el mismo método del [Sprint 2](Reporte-de-Perfilamiento-—-Sprint-2), con el script [`perfilar-hu.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/desempeno/perfilar-hu.sh) **sin modificar**:

- **Qué recorre:** HU01 a HU08 por `adb`, sin escribir en el backend (los formularios se abren y se validan, pero no se guardan).
- **Qué registra al terminar cada historia:** memoria con `dumpsys meminfo` (PSS total, heap de Java y heap nativo), fluidez con `dumpsys gfxinfo` (fotogramas, porcentaje con tirones, percentiles 50 y 90) y CPU de la app a partir de `/proc/<pid>/stat`.
- **Además:** arranque en frío y en caliente con `am start -W` (mediana de 5) y la memoria en 5 vueltas seguidas por las pantallas de consulta, para detectar fugas.
- **APK:** el build type `perfil` en ambas versiones (R8, sin depuración, apunta a BackVynils local).
- **Backend:** BackVynils local con los mismos datos para todo. Al terminar, el contenido de `/albums`, `/bands`, `/musicians`, `/collectors` y `/prizes` era idéntico al del inicio ([inicio](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/backend-snapshot-inicio.txt), [fin](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/backend-snapshot-fin.txt)).

**Cambios respecto al Sprint 2**, todos para tener cifras más fiables:

- **3 rondas por versión y dispositivo, alternadas** (antes, después, antes, después, antes, después) en el mismo emulador, uno tras otro. El orden fue fijo: en cada ronda corrió primero el "antes". Las tablas muestran la **mediana de las 3 rondas** de cada celda. En el Sprint 2 fue una sola corrida.
- **Trazas de Perfetto** en lugar de las capturas del Android Studio Profiler (sección 3).

**Dispositivos:** los mismos tres emuladores del Sprint 2, arrancados sin ventana (`-no-window`) por el script del ciclo. Equipo anfitrión: Apple M1 Pro, 10 núcleos, 32 GB.

| Dispositivo | Android | API | Resolución |
|---|---|---|---|
| Emulador Pixel 2 (`Vinilos_API22`) | 5.1.1 | 22 | 1080 × 1920 |
| Emulador Pixel 4 (`Vinilos_API29`) | 10 | 29 | 1080 × 2280 |
| Emulador Medium Phone (`Medium_Phone_API_37.0`) | 17 | 37 | 1080 × 2400 |

Datos crudos: carpeta `pruebas/sprint-3/perfilamiento/` de la wiki. Por dispositivo y versión hay un CSV con la mediana (`api29-antes.csv`, `api29-despues.csv`, …), los CSV de cada ronda (`api29-antes-r1.csv` … `r3`) y un resumen con mínimos y máximos (`api29-resumen.json`). Ejemplo: [`api29-despues.csv`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-despues.csv).

## 3. Trazas de Perfetto (equivalente al Profiler)

En el Sprint 2 se tomaron capturas del Android Studio Profiler con la interfaz gráfica. En este sprint no se pudo manejar esa interfaz de forma automática, así que se grabaron trazas de Perfetto con `adb shell perfetto`, que es el motor que usa el Profiler en las versiones recientes.

- **Qué hay:** una traza por historia (HU01 a HU08), versión y dispositivo, en API 29 y API 37: 32 archivos `.perfetto-trace`, de 0,9 a 4,6 MB cada uno (77 MB en total, junto con el resto de la carpeta). Ejemplos: [`api29-antes-HU02.perfetto-trace`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-antes-HU02.perfetto-trace) y [`api29-despues-HU02.perfetto-trace`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-despues-HU02.perfetto-trace).
- **Qué registran:** memoria por proceso cada 250 ms (`linux.process_stats`), CPU y memoria del sistema cada 500 ms (`linux.sys_stats`), planificación de hilos y frecuencia de CPU (`ftrace`) y las marcas de la app (`atrace`: `view`, `gfx`, `am`), como `Choreographer#doFrame`. La configuración está en [`perfetto-config.txt`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/perfetto-config.txt).
- **Cómo abrirlas:** arrastrar el archivo a https://ui.perfetto.dev. Se ven los hilos del proceso `co.edu.uniandes.vinilos`, la CPU por hilo y las marcas de cada fotograma. Para comparar, abrir la traza del "antes" y la del "después" de la misma historia.
- **Cómo se grabaron:** [`perfetto-hu.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/perfetto-hu.sh) es una copia de `perfilar-hu.sh` con el mismo recorrido de HU01 a HU08. Cada historia arranca y detiene una traza.
- **No se usan para las tablas.** Es una pasada aparte, con el costo de grabar. Sus CSV están en `con-traza-*.csv`.
- **Límite:** las trazas no se analizaron con `trace_processor` en esta sesión. Solo se verificó que contienen las marcas de la app (`Choreographer#doFrame`, `traversal`). No se grabaron en API 22: no se pidió y Perfetto viene incluido desde Android 9.

## 4. Resultados por dispositivo (script)

APK `perfil`. En API 22 el emulador no calcula PSS ni tirones, así que se compara el heap de Java asignado. Δ negativo es mejora. Las tablas son la mediana de 3 rondas. La CPU se mide en ticks de 10 ms, así que las historias de 30 a 50 ms (HU03, HU05, HU06) cambian un 20 % a 33 % con una diferencia de un solo tick.

#### API 22

Arranque en frío: 249 ms → 251 ms (+1 %). En caliente: 73 ms → 63 ms (−14 %).

| HU | Heap de Java (MB) antes | después | Δ | CPU antes (ms) | después | Δ |
|---|---|---|---|---|---|---|
| HU01 Catálogo | 7,2 | 7,2 | 0 % | 550 | 540 | −2 % |
| HU02 Detalle de álbum | 6,9 | 6,9 | 0 % | 290 | 290 | 0 % |
| HU03 Artistas | 7,9 | 7,8 | −1 % | 50 | 50 | 0 % |
| HU04 Detalle de artista | 8,2 | 8,2 | 0 % | 300 | 300 | 0 % |
| HU07 Crear álbum | 9,0 | 9,0 | 0 % | 280 | 270 | −4 % |
| HU05 Coleccionistas | 6,8 | 6,9 | +1 % | 30 | 40 | +33 % |
| HU06 Detalle de coleccionista | 7,6 | 7,6 | 0 % | 50 | 50 | 0 % |
| HU08 Asociar track | 7,2 | 7,2 | 0 % | 390 | 350 | −10 % |

Fugas: heap de Java en 5 vueltas por las pantallas de consulta: antes 8,9, 10,4, 10,5, 10,3, 10,4 MB; después 8,9, 10,4, 10,5, 10,4, 10,4 MB.

#### API 29

Arranque en frío: 286 ms → 267 ms (−7 %; rondas: antes 283 a 306, después 253 a 304). En caliente: 111 ms → 106 ms (−5 %).

| HU | PSS (MB) antes | después | Δ | CPU antes (ms) | después | Δ | Tirones antes | después |
|---|---|---|---|---|---|---|---|---|
| HU01 Catálogo | 41,0 | 44,3 | +8 % | 3870 | 3810 | −2 % | 95,8 % | 95,2 % |
| HU02 Detalle de álbum | 41,8 | 43,0 | +3 % | 2150 | 2080 | −3 % | 93,5 % | 87,7 % |
| HU03 Artistas | 41,2 | 44,5 | +8 % | 180 | 200 | +11 % | 80,0 % | 100,0 % |
| HU04 Detalle de artista | 42,0 | 44,7 | +6 % | 1670 | 1670 | 0 % | 92,8 % | 93,9 % |
| HU07 Crear álbum | 44,9 | 48,6 | +8 % | 1560 | 1470 | −6 % | 85,0 % | 78,0 % |
| HU05 Coleccionistas | 41,3 | 45,5 | +10 % | 160 | 160 | 0 % | 80,0 % | 75,0 % |
| HU06 Detalle de coleccionista | 41,0 | 45,2 | +10 % | 190 | 220 | +16 % | 57,1 % | 66,7 % |
| HU08 Asociar track | 41,6 | 41,0 | −1 % | 2040 | 2110 | +3 % | 86,4 % | 88,9 % |

Fugas: PSS en 5 vueltas por las pantallas de consulta: antes 44,7, 48,8, 48,2, 48,2, 48,1 MB; después 44,5, 48,1, 47,7, 47,6, 47,7 MB.

#### API 37

Arranque en frío: 387 ms → 361 ms (−7 %; rondas: antes 379 a 687, después 353 a 403). En caliente: 116 ms → 135 ms (+16 %).

| HU | PSS (MB) antes | después | Δ | CPU antes (ms) | después | Δ | Tirones antes | después |
|---|---|---|---|---|---|---|---|---|
| HU01 Catálogo | 49,9 | 47,9 | −4 % | 690 | 820 | +19 % | 54,5 % | 65,2 % |
| HU02 Detalle de álbum | 54,9 | 53,0 | −3 % | 410 | 420 | +2 % | 54,3 % | 47,4 % |
| HU03 Artistas | 54,4 | 53,7 | −1 % | 130 | 160 | +23 % | 66,7 % | 60,0 % |
| HU04 Detalle de artista | 55,5 | 53,4 | −4 % | 380 | 320 | −16 % | 48,6 % | 60,6 % |
| HU07 Crear álbum | 55,4 | 54,7 | −1 % | 360 | 370 | +3 % | 86,2 % | 85,7 % |
| HU05 Coleccionistas | 55,1 | 53,1 | −4 % | 110 | 130 | +18 % | 50,0 % | 66,7 % |
| HU06 Detalle de coleccionista | 55,2 | 53,1 | −4 % | 100 | 100 | 0 % | 66,7 % | 66,7 % |
| HU08 Asociar track | 49,8 | 49,2 | −1 % | 530 | 600 | +13 % | 60,7 % | 75,9 % |

Fugas: PSS en 5 vueltas por las pantallas de consulta: antes 43,2, 43,6, 44,0, 44,0, 44,0 MB; después 42,4, 43,1, 43,1, 43,5, 39,8 MB. La vuelta 5 del "después" baja (39,8 y 39,6 MB en las rondas 2 y 3, 43,7 en la ronda 1): es una bajada, no un crecimiento.

**Cómo leer la dispersión.** Entre rondas, el PSS de una misma celda varía varios MB, y en API 29 y API 37 los rangos del "antes" y el "después" se solapan en las 8 historias. Por ejemplo, HU01 en API 29: antes 35,7 a 42,6 MB, después 40,1 a 54,9 MB; en API 37: 49,3 a 53,1 contra 47,8 a 55,9. Los mínimos y máximos de cada celda están en los archivos `apiNN-resumen.json`; las diferencias por ronda, en la tabla del inicio.

## 5. La portada de Wikimedia (DEF-07)

El Sprint 2 reportó que las imágenes de Wikimedia respondían 403 ([DEF-07 (#83)](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/83)). El Sprint 3 lo corrigió con un User-Agent propio ([#103](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/103)). En los datos del backend local hay imágenes alojadas en `upload.wikimedia.org` (al menos una portada de álbum, además de imágenes de músicos, bandas y coleccionistas), así que la versión "después" decodifica más bitmaps.

Para comprobarlo, en API 29 se instaló cada APK, se abrió el catálogo, se esperaron 12 s y se guardaron una captura y el `dumpsys meminfo` completo (una sola medición por versión, no la mediana):

| Antes | Después |
|---|---|
| ![Catálogo antes](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-antes-catalogo.png) | ![Catálogo después](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-despues-catalogo.png) |

- En "A Night at the Opera" (imagen de Wikimedia) el "antes" muestra el marcador de posición y el "después" muestra la portada.
- En esa medición, el PSS total pasa de 33,0 a 47,0 MB, el PSS del heap nativo de 14,8 a 28,8 MB y el heap nativo asignado (la medida de las tablas) de 33,1 a 37,3 MB (KB ÷ 1024, como en el script). Es una sola medición recién arrancada la app: muestra que la portada se decodifica, no cuánto cuesta en las medianas, que no van en una sola dirección (sección 4).
- Datos: [`api29-antes-meminfo-catalogo.txt`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-antes-meminfo-catalogo.txt) y [`api29-despues-meminfo-catalogo.txt`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/api29-despues-meminfo-catalogo.txt).

## 6. Hallazgos

| # | Hallazgo | Evidencia | Acción |
|---|---|---|---|
| 1 | Sin regresión en API 22: el heap de Java es igual en las 8 HU y la CPU cambia dentro de un tick o dos | Sección 4, API 22 | — |
| 2 | El PSS de API 29 (mediana −1 % a +10 %) y el de API 37 (−1 % a −4 %) están dentro del ruido: en los dos el "después" sale por encima en la ronda 1 y por debajo o igual en la ronda 2, y la pasada con trazas da diferencias en ambos sentidos | Tabla del inicio, `apiNN-resumen.json` y `con-traza-*.csv` | — |
| 3 | La portada de Wikimedia ahora se decodifica (DEF-07 corregido); es la única diferencia con evidencia directa | Sección 5 | Si se quiere medir su costo, hacer más rondas o medir el tamaño de decodificación |
| 4 | Sin señales de fuga: en 5 vueltas la memoria se estabiliza desde la vuelta 2 en las tres versiones de Android y no crece | Sección 4, filas "Fugas" | — |
| 5 | La CPU de HU01 en API 37 es mayor en el "después" en las 3 rondas (antes 600, 690, 820 ms; después 790, 820, 980 ms; mediana +19 %), pero las rondas 2 y 3 corrieron con API 22 a la vez (sección 7) y en la pasada con trazas salió al revés (720 → 670 ms) | Sección 4 y `con-traza-api37-*.csv` | No concluyente |
| 6 | Arranque sin cambio apreciable: en frío los rangos de las rondas se solapan en API 29 y 37 (los pares van en ambos sentidos) y queda igual en API 22. En caliente, API 37 pasa de 116 a 135 ms, con rangos solapados (antes 81 a 121 ms, después 99 a 152 ms) | Sección 4 | — |
| 7 | Los tirones en API 29 van de 57 % a 100 % (78 % a 96 % en las HU con más de 80 fotogramas; HU03, HU05 y HU06 miden solo 4 a 7 fotogramas). No se puede concluir nada sobre fluidez con este dispositivo | Sección 4, API 29 | Medir fluidez en un teléfono físico |
| 8 | En API 29 los valores absolutos no son comparables con los del Sprint 2. El "antes" de hoy es el "después" del Sprint 2: la CPU de HU01 es de unos 3.800 ms contra 940 ms entonces, y el PSS es de 41 a 45 MB contra 47 a 54 MB. En API 37 sí se parecen (PSS 50 a 55 MB contra 49 a 60 MB; CPU de HU01 690 contra 670 ms). Los emuladores se arrancaron sin ventana y el equipo estaba cargado | Secciones 4 y 7 | Solo vale la comparación antes/después de cada página |

## 7. Límites

- **Emuladores, no dispositivos físicos.** Como dice la [Estrategia (sección 7)](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3#7-análisis-de-desempeño), no hubo teléfonos propios conectables, así que se midió en los 3 emuladores del Sprint 2 y en **un solo corte final** (antes = fin del Sprint 2, después = `develop` al iniciar la medición). Esto no corrige la limitación del Sprint 2; sigue pendiente. La comparación antes/después sigue siendo válida porque usa el mismo emulador.
- **Sin ventana y con el equipo cargado.** Los emuladores corren con `-no-window`, lo que probablemente significa render por software (no se verificó el modo gráfico). El portátil tenía otros procesos activos durante la medición (Spotlight, Docker, Figma) (carga entre 3 y 15). Los tirones en API 29 quedaron altos (57 % a 100 %) y la CPU absoluta es mucho mayor que en el Sprint 2.
- **API 22 y API 37 se midieron en parte a la vez.** Por pedido del equipo, la corrida de API 22 arrancó mientras API 37 hacía sus rondas 2 y 3 (de las 00:22:16 a las 00:41:17). La ronda 1 de API 37 corrió sola. En la ronda 2, el "antes" corrió casi solo (00:18 a 00:23:55) y el "después" entero en paralelo, así que ese par no es equivalente. Además, el orden fue fijo ("antes" primero en cada ronda). La CPU de HU01 en API 37 sube de ronda en ronda (antes: 600, 690, 820 ms), lo que puede reflejar esa carga compartida. Las tablas comparan medianas, no pares. El registro de horas está en [`log-corridas-api29-api37.txt`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/log-corridas-api29-api37.txt) y [`log-corridas-api22.txt`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/log-corridas-api22.txt).
- **Primera corrida descartada.** Una primera corrida de API 29 se detuvo a medias para repetirla con 3 rondas; su CSV parcial se conserva como [`descartada-api29-antes-parcial.csv`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/descartada-api29-antes-parcial.csv) y no entra en las tablas.
- **3 rondas por versión.** Es mejor que una, pero sigue siendo poco. La CPU y los tirones tienen ruido; la memoria (heap de Java y nativo) es la medida más estable, y el PSS en API 29 y 37 varía varios MB entre rondas.
- **Android 5.1 en emulador** no calcula el PSS ni los tirones. Allí se usa el heap de Java asignado.
- **Sin Android Studio Profiler.** Se reemplazó por trazas de Perfetto (sección 3), que no se analizaron con `trace_processor`. No hay Network Inspector: la comparación de red del Sprint 2 no se repitió.
- **Backend local.** La latencia de Heroku no está incluida. Las imágenes sí salen a internet (Wikimedia, Pinterest y otros hosts).
- **Un solo corte.** No se midió el estado intermedio del sprint, así que no se puede atribuir cada diferencia a un PR concreto; la sección 5 relaciona DEF-07 con la memoria solo por la comprobación de la captura y `meminfo`. Tampoco incluye los ajustes del Scanner (#118, #119), que entraron a `develop` durante la medición.

## 8. Cómo repetirlo

Compilar los dos APK. El "antes" sale del tag `v2.0-sprint2`:

```bash
git worktree add ../perf-antes v2.0-sprint2
(cd ../perf-antes && ./gradlew assemblePerfil)
./gradlew assemblePerfil
```

SHA-256 de los APK medidos: antes `be4f76f4d7f367a73fa33d874514573a4d68662babe247283a3f15cc57b98f2a`, después `774f7082b600b1b7933082db47df8aba66969e15ff29971f41953a5670c55b2d`. Backend: BackVynils local en Docker, en `http://10.0.2.2:3000/` desde el emulador ([Estrategia, sección 4](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3#4-ambientes)). Emuladores: `emulator -avd <AVD> -no-window -no-audio -no-boot-anim -no-snapshot-save`.

Correr el script en cada emulador, alternando antes y después, 3 rondas. Con varios dispositivos conectados, usar `ANDROID_SERIAL`:

```bash
for r in 1 2 3; do
  for v in antes despues; do
    ANDROID_SERIAL=emulator-5556 ./docs/desempeno/perfilar-hu.sh ruta/$v.apk $v > api29-$v-r$r.csv
  done
done
```

Sacar la mediana de las rondas con [`agregar.py`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/agregar.py) (`python3 agregar.py <carpeta con los csv> 29`) y, para las trazas, correr [`perfetto-hu.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/perfilamiento/perfetto-hu.sh) (junto con `perfetto-config.txt`): `./perfetto-hu.sh ruta/app.apk etiqueta carpeta-de-salida`.

Para el Profiler gráfico: **View → Tool Windows → Profiler**, elegir el proceso `co.edu.uniandes.vinilos`, la tarea **View Live Telemetry** y **Start profiler task from: Now**.
