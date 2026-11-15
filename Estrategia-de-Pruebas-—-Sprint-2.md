# Estrategia de Pruebas — Sprint 2

> **Estado:** Sprint 2 (iteración 2). Extiende la [estrategia del Sprint 1](Sprint-No.1-‐-Iteración-No.-1-de-Desarrollo#6-estrategia-de-pruebas) con HU03, HU04 y HU07, y con las HU05, HU06 y HU08 adelantadas del Sprint 3. Añade análisis de desempeño y análisis estático.

## 1. Objetivo y alcance

**Objetivo:** verificar que las historias de la iteración 2 cumplen sus escenarios principales y alternos, que las del Sprint 1 siguen funcionando (regresión) y que la app mantiene un desempeño aceptable.

| Alcance | Historias |
|---|---|
| Nuevas del Sprint 2 | HU03 listado de artistas, HU04 detalle de artista, HU07 crear álbum |
| Regresión del Sprint 1 | HU01 catálogo de álbumes, HU02 detalle de álbum |
| Adelantadas del Sprint 3 (ya implementadas) | HU05 listado de coleccionistas, HU06 detalle de coleccionista, HU08 asociar tracks a un álbum |

Las 5 historias de las iteraciones 1 y 2 son HU01, HU02, HU03, HU04 y HU07. Las tres adelantadas se prueban con el mismo rigor, pero su entrega formal es en el Sprint 3.

Fuera de alcance: accesibilidad y reconocimiento aleatorio (Sprint 3).

## 2. Niveles y tipos de prueba

| Tipo | Qué cubre | Herramienta | Datos | Dónde |
|---|---|---|---|---|
| Unitaria | ViewModels, validación de formularios, modelos, `MemoryCache` | JUnit, coroutines-test | Fakes de los repositorios (`FakeAlbumRepository`, `FakeArtistRepository`, `FakeCollectorRepository`) | `app/src/test` (100 pruebas tras el [PR #78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78)) |
| Integración HTTP | Service Adapters y repositorios contra el contrato REST: mapeo de DTO, 404, 400, invalidación de caché, paralelismo | MockWebServer (`respondByPath` responde por ruta) | Respuestas JSON simuladas | `app/src/test`, paquetes `data.remote` y `data.repository` |
| UI / E2E automatizada | Flujos de cada HU sobre la UI real, estados vacío / error / carga y navegación | Espresso (`pressBack`) y Compose UI Test (`createAndroidComposeRule`) | Repositorios falsos con datos deterministas y errores controlados | `app/src/androidTest` (43 pruebas) |
| Exploratoria / recorrido manual | Las 8 HU sobre el APK y el backend real, con video y capturas | Emulador API 37 y BackVynils local | Datos semilla de BackVynils | `docs/evidencias/sprint-2/HUxx-*.png` |
| Rendimiento / perfilamiento | Memoria, fotogramas, CPU y arranque por HU | `adb`, `dumpsys`, scripts del repo | Datos semilla de BackVynils local | Sección 6 |
| Análisis estático | Defectos de calidad, compatibilidad con API 22 y recursos sin usar | Android Lint con `checkAllWarnings` | Código fuente | Sección 7 |

Las pruebas de UI usan Compose UI Test para las aserciones (Espresso no ve los nodos de Compose) y Espresso para acciones del sistema, ambas sobre `AndroidJUnitRunner`.

## 3. Pruebas E2E automatizadas por historia

Cada caso es una prueba con el identificador `cpNN` en su nombre. Los casos CP-01 a CP-11 vienen del Sprint 1 (CP-07, CP-08 y CP-09 no son E2E automatizados; ver la [estrategia del Sprint 1](Sprint-No.1-‐-Iteración-No.-1-de-Desarrollo#7-inventario-de-pruebas)).

| HU | Archivo | Casos |
|---|---|---|
| HU01 | `AlbumCatalogTest` (5) | CP-01 con álbumes muestra lista con nombre y artista; CP-02 sin álbumes muestra estado vacío; CP-03 API inaccesible muestra error y Reintentar carga la lista; CP-04 respuesta demorada muestra el indicador de carga. La quinta, `barraInferior_pestanaColeccionistas_yRegresoAAlbumes`, cubre la navegación de la barra inferior. |
| HU02 | `AlbumDetailNavigationTest` (5) | CP-05 seleccionar álbum muestra su detalle; CP-06 Atrás del sistema regresa al catálogo; CP-10 flujo catálogo, detalle y volver con la barra; CP-11 comentarios o mensaje si no hay. La quinta, `detalleConErrorDeRed_muestraReintentar_yRecupera`, cubre el error de red del detalle y su recuperación. |
| HU04 | `ArtistDetailTest` (5) | CP-12 desde el álbum muestra datos, álbumes y premios del artista; CP-13 banda sin álbumes ni premios muestra mensajes vacíos; CP-14 artista inexistente informa y permite volver; CP-15 error de red muestra Reintentar y recupera; CP-16 seleccionar un álbum del artista lo abre y Atrás regresa |
| HU03 | `ArtistListTest` (4) | CP-17 con artistas muestra músicos y bandas; CP-18 sin artistas muestra estado vacío; CP-19 API inaccesible muestra error y Reintentar carga la lista; CP-20 seleccionar una banda abre su detalle y Atrás regresa al listado |
| HU07 | `CreateAlbumTest` (10) | CP-21 guardar vacío muestra un error por campo y no envía; CP-22 fecha inexistente; CP-23 fecha futura; CP-24 URL sin http y desaparece al corregir; CP-25 músico: crea el álbum, lo asocia y aparece en el catálogo; CP-26 banda: asocia con el recurso de bandas; CP-27 fallo de red conserva los datos; CP-28 fallo al asociar, Reintentar no duplica el álbum; CP-29 mientras envía, el botón se deshabilita y hay una sola solicitud; CP-37 sin artistas, guardar no cierra la app y Reintentar los carga |
| HU05 | `CollectorTest` (7) | CP-30 con coleccionistas muestra nombre y cantidad de álbumes; CP-31 sin coleccionistas muestra estado vacío; CP-32 API inaccesible muestra error y Reintentar |
| HU06 | `CollectorTest` | CP-33 seleccionar coleccionista muestra contacto, gustos y colección y Atrás regresa; CP-34 sin gustos ni colección muestra mensajes vacíos; CP-35 coleccionista inexistente informa y permite volver; CP-36 desde el detalle abre el artista favorito y un álbum de la colección |
| HU08 | `AssociateTrackUiTest` (6) | CP-38 desde el detalle muestra el álbum y sus tracks; CP-39 guardar vacío muestra errores y no envía; CP-40 duración inválida muestra error; CP-41 datos válidos regresan al detalle y muestran el track nuevo; CP-42 fallo de red conserva los datos; CP-43 mientras envía, el botón se deshabilita y hay una sola solicitud |

`ExampleInstrumentedTest` (1) verifica el contexto de la app. Total: 1 + 5 + 5 + 5 + 4 + 10 + 7 + 6 = 43 pruebas.

### Pruebas de integración y unitarias relevantes del sprint

| Prueba | Qué verifica | PR |
|---|---|---|
| `listado_pideMusicosYBandasEnParalelo` | Con 600 ms de retraso por recurso, el listado tarda menos de 1.100 ms (en serie serían 1.200 ms o más) | [#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76) |
| `indicePorPremiacion_ubicaCadaPremiacionEnSuPremio` | El índice premiación → premio es correcto | [#74](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/74) |
| `MemoryCacheTest` | Vencimiento, descarte LRU, `getOrLoad` sin guardar errores, invalidación | [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) |
| `AlbumRepositoryCacheTest` | Dos lecturas hacen una sola petición; asociar un track o un artista invalida la caché | [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) |
| Doble envío, `refresh` con datos nuevos y con fallo de red | Regresiones de DEF-03 y DEF-04 | [#68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |

## 4. Ambientes

| Ambiente | API / Android | Resolución | Uso |
|---|---|---|---|
| Emulador Pixel 2 | API 22 (Android 5.1.1) | 1080x1920 | Versión mínima soportada |
| Emulador Pixel 4 | API 29 (Android 10) | 1080x2280 | Versión intermedia |
| Emulador Medium Phone | API 37 (Android 17) | 1080x2400 | Versión objetivo (`targetSdk 37`) |

| Backend | Build | URL |
|---|---|---|
| BackVynils local en Docker | debug | `http://10.0.2.2:3000/` |
| BackVynils en Heroku | release | `https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/` |

Las herramientas son Android Studio, JDK 17 y el Gradle wrapper del repositorio.

## 5. Estrategia contra daños colaterales

| Medida | Cómo |
|---|---|
| Regresión completa en cada PR | Se ejecutan las pruebas unitarias y las 43 de UI antes de integrar, no solo las de la HU tocada |
| Tres versiones de Android | Las 43 pruebas se ejecutan en API 22, 29 y 37, para detectar problemas de compatibilidad (por ejemplo `Map.putIfAbsent` requiere API 24; ver [Micro‐optimizaciones](Micro‐optimizaciones-—-Sprint-2)) |
| Repositorios falsos | Las pruebas de UI no dependen de la red, así que un fallo del backend no oculta ni simula una regresión |
| Contrato HTTP aparte | MockWebServer verifica el contrato REST sin la UI |
| Caché con invalidación probada | Cada escritura que cambia datos tiene una prueba que comprueba que se invalida |
| Lint sin advertencias | `abortOnError` rompe el build si aparece una advertencia nueva |
| Code review antes de integrar | El review de la pila #63, #65 y #66 encontró DEF-03 a DEF-06 antes de llegar a `develop` |
| Integración con *squash and merge* | Un commit por PR, fácil de revertir |

## 6. Análisis de desempeño

### 6.1 Qué se mide

Por historia de usuario (HU01 a HU08) y por pantalla:

| Métrica | Fuente | Qué indica |
|---|---|---|
| Memoria: heap Java, heap nativo y PSS | `dumpsys meminfo` | Consumo y fugas (crecimiento sostenido al recorrer las pantallas) |
| Fotogramas renderizados y % con tirones; percentiles | `dumpsys gfxinfo` | Fluidez del desplazamiento |
| CPU en reposo y en uso | `top` / `dumpsys cpuinfo` | Trabajo innecesario en segundo plano |
| Arranque en frío y en caliente | `TotalTime` de `am start -W` | Tiempo hasta el primer dibujo (referencia de Android vitals: excesivo desde 5 s en frío y 1,5 s en caliente) |
| Tamaño del APK | Archivo `app-release.apk` | Efecto de R8 (8,2 MB a 1,7 MB, [PR #79](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/79)) |
| Violaciones de StrictMode | `logcat`, etiqueta `StrictMode` | Red o disco en el hilo principal (riesgo de ANR) |

### 6.2 Cómo se mide

- **Android Studio Profiler** (herramienta del codelab del curso): *Live Telemetry* para CPU, hilos y memoria por categoría, y *App Inspection → Network Inspector* para las peticiones HTTP. Se usó en API 29 y 37 con los APK de depuración de cada versión, recorriendo HU01–HU04 y HU07 y capturando la ventana al terminar cada una ([capturas](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/desempeno/sprint-2/profiler)). En API 22 no se puede: el Profiler exige API 26 o superior.
- **Script por HU:** [`docs/desempeno/perfilar-hu.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/desempeno/perfilar-hu.sh) lleva la app a la pantalla de cada HU y registra las métricas anteriores. La primera medición del sprint (T20) usó [`docs/desempeno/medir-desempeno.sh`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/desempeno/medir-desempeno.sh).
- **Build `perfil`:** es un build release (con R8) apuntando a BackVynils local, para que mida el código que se entrega y no dependa de la latencia de un servidor remoto.
- **Repeticiones:** el arranque en frío y en caliente se mide 5 veces y se reporta la mediana. El resto de métricas es de una corrida por versión y dispositivo; por eso la memoria, que es la más estable, es la medida principal.
- **Antes y después:** se mide el mismo recorrido con el mismo script, el mismo emulador y los mismos datos, una vez sobre el código anterior a las optimizaciones (commit `8fc05b9`) y otra con todas aplicadas ([PR #74](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/74) Lint y Kotlin, [#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76) ANR, [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) memoria, [#79](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/79) R8). La comparación se hace métrica por métrica y las conclusiones se limitan a lo que el emulador permite afirmar.
- **Línea base:** [`docs/desempeno/sprint-2/analisis-desempeno.md`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/desempeno/sprint-2/analisis-desempeno.md) (2026-11-04, API 37, sin R8, Firebase).

El script y el build type `perfil` entraron en [PR #85](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/85).

### 6.3 Por qué emuladores

El perfilamiento se hizo en los tres emuladores de la sección 4 y no en dispositivos físicos. Fue una decisión del equipo. Consecuencias:

- Memoria, arranque y CPU son comparables entre mediciones, pero no representan el valor absoluto de un teléfono real.
- La fluidez (tirones) es la métrica menos confiable: el emulador renderiza sin la GPU de un teléfono. Sirve para comparar antes y después, no para afirmar que la app va fluida en un dispositivo.
- Los tiempos de red dependen del backend local, no de una red móvil.

### 6.4 Dónde quedan los resultados

| Lugar | Contenido |
|---|---|
| Wiki: `Reporte-de-Perfilamiento-—-Sprint-2` | Resultados por HU y por emulador, comparación antes y después, conclusiones |
| Repo: `docs/desempeno/sprint-2/` | Datos crudos (`medicion.txt`), análisis de la línea base y reportes de Lint (`lint/antes-lint.txt`, `lint/despues-lint.txt`) |

## 7. Análisis estático (Lint)

Lint corre con `checkAllWarnings = true` y `abortOnError = true` (`app/build.gradle.kts`). Las comprobaciones ignoradas están documentadas con su razón en [`app/lint.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/lint.xml). Resultado del [PR #74](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/74): 36 advertencias antes, 0 después (34 antes con la configuración por defecto). Detalle en [Micro‐optimizaciones](Micro‐optimizaciones-—-Sprint-2#2-lint).

## 8. Criterios de entrada y salida

- **Entrada:** la HU o el cambio está en un PR que compila, con las pruebas unitarias en verde y Lint sin advertencias.
- **Salida:**
  - 100 % de las pruebas unitarias y de UI pasan en API 22, 29 y 37.
  - El recorrido manual de las 8 HU pasa en API 37, con video y capturas en `docs/evidencias/sprint-2/`.
  - `lintDebug` reporta 0 advertencias.
  - No hay defectos bloqueantes ni altos abiertos.
  - El perfilamiento está publicado en el reporte de la wiki.

## 9. Ejecución

```bash
./gradlew testDebugUnitTest            # unitarias e integración HTTP
./gradlew connectedDebugAndroidTest    # UI / E2E (requiere emulador o dispositivo)
./gradlew lintDebug                    # análisis estático
```

Reportes: `app/build/reports/tests/testDebugUnitTest/index.html`, `app/build/reports/androidTests/connected/debug/index.html` y `app/build/reports/lint-results-debug.html`.

## 10. Reporte de defectos

Cada defecto es un issue con la etiqueta `bug` y la HU afectada.

| ID | HU / Caso | Severidad | Resultado observado | Issue | Estado |
|---|---|---|---|---|---|
| DEF-03 | HU07, HU08 | Alta | Guardar dos veces seguidas creaba el álbum o el track duplicado: el botón se rehabilitaba durante la animación de salida | [#69](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/69) | Corregido en [PR #68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |
| DEF-04 | HU08 | Media | Al asociar un track el detalle volvía arriba y el track nuevo quedaba fuera de la vista; lo mismo en el catálogo al crear un álbum | [#70](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/70) | Corregido en [PR #68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) (`refresh()` sin pasar por `Loading`) |
| DEF-05 | HU08 | Baja | La duración aceptaba minutos de tres cifras (`999:59`) | [#71](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/71) | Corregido en [PR #68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) (`m:ss` o `mm:ss`) |
| DEF-06 | HU08 | Baja | Un 200 sin id en el cuerpo se mostraba como error e invitaba a reintentar, duplicando el track | [#72](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/72) | Corregido en [PR #68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |
| DEF-07 | Transversal | Baja | Imágenes alojadas en Wikimedia responden 403 y se vuelven a pedir en cada visita (encontrado con el Network Inspector) | [#83](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/83) | Abierto: datos del backend |

DEF-01 y DEF-02 son del [Sprint 1](Sprint-No.1-‐-Iteración-No.-1-de-Desarrollo#8-reporte-de-defectos). Los DEF-03 a DEF-06 los encontró el code review de la pila del Sprint 2.

## 11. Resultados

| Prueba | Resultado | Evidencia |
|---|---|---|
| Unitarias e integración HTTP | 100 de 100 | `./gradlew testDebugUnitTest` |
| Espresso (E2E de las 8 HU) | 43 de 43 en API 22, 29 y 37 | [JUnit XML por dispositivo](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/pruebas/sprint-2/espresso) |
| Regresión tras cada PR de optimización | 43 de 43 en API 29 | PRs [#74](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/74), [#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76), [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) |
| Lint (`checkAllWarnings`) | 0 advertencias (antes: 36) | [Reportes antes/después](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/desempeno/sprint-2/lint) |
| Recorrido manual de las 8 HU | Sin fallas; álbum y track creados existen en el backend | [Capturas y videos](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/evidencias/sprint-2) |
| Perfilamiento (3 emuladores) | Memoria −13 % a −24 % (PSS, API 29 y 37) y −33 % a −48 % (heap, API 22); arranque en frío −13 % a −19 % | [Reporte de Perfilamiento — Sprint 2](Reporte-de-Perfilamiento-—-Sprint-2) |
| Defectos | 5 nuevos (DEF-03 a DEF-07): 4 corregidos, 1 abierto | Sección 10 |

Resumen en el repositorio: [`docs/pruebas/sprint-2/resultados.md`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-2/resultados.md).
