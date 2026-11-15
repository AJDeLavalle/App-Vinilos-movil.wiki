# Sprint 2 — Iteración 2 | App Vinilos Móvil

> **Equipo:** Oozma Kappa — Grupo 01  
> **Producto:** Aplicación móvil nativa Android para Vinilos  
> **Tecnología:** Kotlin, Jetpack Compose, MVVM, Repository y Service Adapter  
> **Objetivo del sprint (plan de [Requerimientos](Requerimientos#2-plan-por-sprint)):** artistas y la primera HU de escritura (crear álbum), para completar las 5 HU obligatorias al cierre de la iteración 2.  
> **Estado de la entrega:** Release [`v2.0-sprint2`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2) sobre `main`. Merge de `develop` a `main` en [PR #87](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/87), commit `62df5d1`.

## 1. Índice de la entrega

| Evidencia solicitada | Sección | Enlace o estado |
|---|---|---|
| APK listo para instalar | [APK](#2-apk-listo-para-instalar) | [Release `v2.0-sprint2`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2) |
| Código fuente | [Repositorio](#3-repositorio-y-gitflow) | [Repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil), rama `main` |
| Historias de usuario implementadas | [Historias de usuario](#4-historias-de-usuario) | HU03, HU04 y HU07 del sprint; HU05, HU06 y HU08 adelantadas del Sprint 3 |
| Diseño arquitectónico | [Arquitectura](#5-diseño-arquitectónico-mvvm--repository--service-adapter) | [Arquitectura del Sistema](Arquitectura-del-Sistema) |
| Estrategia de pruebas | [Estrategia](#6-estrategia-de-pruebas) | [Estrategia de Pruebas — Sprint 2](Estrategia-de-Pruebas-—-Sprint-2) |
| Inventario de pruebas | [Inventario](#7-inventario-de-pruebas) | CP-01 a CP-43 |
| Resultados de pruebas | [Resultados](#71-resultados) | 43/43 Espresso en API 22, 29 y 37; 100/100 unitarias; Lint 0 |
| Reporte de defectos | [Defectos](#8-reporte-de-defectos) | DEF-03 a DEF-08: 5 corregidos, 1 abierto |
| Micro-optimizaciones | [Desempeño](#9-desempeño) | [Micro‐optimizaciones — Sprint 2](Micro‐optimizaciones-—-Sprint-2) |
| Reporte de perfilamiento | [Desempeño](#9-desempeño) | [Reporte de Perfilamiento — Sprint 2](Reporte-de-Perfilamiento-—-Sprint-2) |
| Retrospectiva del Sprint 1 | [Retrospectiva](#10-retrospectiva-del-sprint-1) | [Retrospectiva del Sprint 1](Retrospectiva-del-Sprint-1-—-Iteración-No.-1) |
| Actas de reuniones | [Repositorio](#3-repositorio-y-gitflow) | Semana 5 y semana 6 ([evidencia semana 6](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semana_6.pdf)) |

## 2. APK listo para instalar

| Campo | Registro |
|---|---|
| Versión / tag | [`v2.0-sprint2`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2), sobre la rama `main` |
| APK descargable | [`vinilos-v2.0-sprint2.apk`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2) (1,7 MB, versión 2.0, Android 5.1 o superior, backend en Heroku) |
| Variante | `release` con R8 (~1,7 MB), firmada con la llave de debug e instalable directamente |
| Backend | BackVynils en Heroku: `https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/`. No requiere levantar el backend local. El backend de Firebase del Sprint 1 dejó de responder el 14 de noviembre ([DEF-07](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/80)) |
| Android mínimo / target SDK | minSdk 22 (Android 5.1 Lollipop) / targetSdk 37 |
| Validación | APK release instalado en Android 5.1 (API 22): catálogo, detalle de álbum, artista y coleccionista, sin cierres ([#79](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/79), [#81](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/81)) |
| Versión anterior | [`v1.2-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.2-sprint1) |

**Instalación:** descargar el APK en el teléfono y abrirlo (permitir orígenes desconocidos), o con `adb install`.

**Compilación local:** `./gradlew assembleRelease` genera el APK de entrega (Heroku) y `./gradlew assembleDebug` el de desarrollo (BackVynils local en `http://10.0.2.2:3000/`). Detalle en el [README](https://github.com/AJDeLavalle/App-Vinilos-movil#readme).

## 3. Repositorio y GitFlow

| Elemento | Enlace |
|---|---|
| Repositorio | [Código fuente](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| README | [README](https://github.com/AJDeLavalle/App-Vinilos-movil#readme) |
| Tablero | [Projects](https://github.com/AJDeLavalle/App-Vinilos-movil/projects) |
| Labels | [Labels](https://github.com/AJDeLavalle/App-Vinilos-movil/labels) |
| Milestones | [Milestones](https://github.com/AJDeLavalle/App-Vinilos-movil/milestones) |
| Issues | [Issues](https://github.com/AJDeLavalle/App-Vinilos-movil/issues) |
| Pull requests | [Pull requests](https://github.com/AJDeLavalle/App-Vinilos-movil/pulls?q=is%3Apr) |

### GitFlow

- `feature/*` → `develop`: cada cambio entra por PR con *squash and merge*.
- `develop` → `main`: al cierre de la iteración, por PR con *merge commit*, y se etiqueta la release `v2.0-sprint2`.

PRs del Sprint 2 integrados en `develop` (el [#61](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/61) entró a `develop` a través del [#63](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/63)):

| PR | Título |
|---|---|
| [#60](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/60) | T15: detalle de artista con álbumes y premios |
| [#61](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/61) | T13/T14: listado de artistas |
| [#62](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/62) | T16: diseño del formulario de crear álbum |
| [#63](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/63) | T13/T14 y T22–T24: listado de artistas y coleccionistas (HU03, HU05, HU06) |
| [#64](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/64) | T20: primera medición de desempeño |
| [#65](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/65) | T17/T18: crear álbum |
| [#66](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/66) | T25/T26: asociar tracks a un álbum |
| [#67](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/67) | build: gradlew con permiso de ejecución |
| [#68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) | fix: hallazgos del code review de la pila del Sprint 2 |
| [#74](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/74) | perf: micro-optimizaciones guiadas por Lint |
| [#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76) | perf: corrutinas en paralelo y StrictMode para evitar ANR |
| [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) | perf: memoria con caché acotada, un solo cliente HTTP y Coil configurado |
| [#79](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/79) | perf: R8 activado con reglas para los DTO de Gson |
| [#81](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/81) | build: el APK release usa BackVynils en Heroku |

Sobre `main` queda el merge de `develop` y la etiqueta `v2.0-sprint2`. El merge se hizo con merge commit en [PR #87](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/87).

### Actas

| Semana | Acta |
|---|---|
| 5 | [Daily 1, 03-nov-2026](https://github.com/user-attachments/files/34506324/ACTA.DE.REUNION.NUMERO.1.SPRINT.2.pdf), [Daily 2, 06-nov-2026](https://github.com/user-attachments/files/34506345/ACTA.DE.REUNION.NUMERO.2.SPRINT.2.pdf) |
| 6 | [Daily 3, 10-nov-2026](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S2_03_2026-11-10.pdf), [Daily 4, 14-nov-2026](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S2_04_2026-11-14.pdf) |
| Semana 6, un solo PDF | [Evidencia de reuniones](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semana_6.pdf) |


## 4. Historias de usuario

Evidencias en [`docs/evidencias/sprint-2/recorrido/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/evidencias/sprint-2/recorrido) (capturas) y [`videos/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/evidencias/sprint-2/videos). Recorrido manual en el emulador API 37.

| HU | Descripción | Estado | PR | Pruebas |
|---|---|---|---|---|
| HU03 | Consultar el listado de artistas (músicos y bandas) | Sprint 2 | [#61](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/61), [#63](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/63) | CP-17 a CP-20 |
| HU04 | Consultar el detalle de un artista con álbumes y premios | Sprint 2 | [#60](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/60) | CP-12 a CP-16 |
| HU07 | Crear un álbum y asociarlo a un artista | Sprint 2 | [#65](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/65) (diseño: [#62](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/62)) | CP-21 a CP-29 y CP-37 |
| HU05 | Consultar el listado de coleccionistas | Adelantada del Sprint 3 | [#63](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/63) | CP-30 a CP-32 |
| HU06 | Consultar el detalle de un coleccionista, con gustos y colección | Adelantada del Sprint 3 | [#63](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/63) | CP-33 a CP-36 |
| HU08 | Asociar tracks a un álbum | Adelantada del Sprint 3 | [#66](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/66) | CP-38 a CP-43 |

Las HU01 y HU02 del Sprint 1 se mantienen y se verifican por regresión (CP-01 a CP-11). Las cinco HU de las iteraciones 1 y 2 son HU01, HU02, HU03, HU04 y HU07.

Los criterios de aceptación de cada HU están en [Requerimientos](Requerimientos); sus escenarios principales y alternos se prueban con los casos de la [estrategia de pruebas](Estrategia-de-Pruebas-—-Sprint-2).

### Capturas y videos

| HU | Capturas | Video |
|---|---|---|
| HU01 | [HU01-cargando](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU01-cargando.png) [HU01-error](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU01-error.png) [HU01-catalogo-tras-reintentar](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU01-catalogo-tras-reintentar.png) | [HU01-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU01-recorrido.mp4) |
| HU02 | [HU02-detalle](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU02-detalle.png) [HU02-tracks](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU02-tracks.png) [HU02-comentarios](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU02-comentarios.png) [HU02-regreso-catalogo](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU02-regreso-catalogo.png) | [HU02-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU02-recorrido.mp4) |
| HU03 | [HU03-artistas](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU03-artistas.png) | [HU03-HU04-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU03-HU04-recorrido.mp4) |
| HU04 | [HU04-detalle-artista](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU04-detalle-artista.png) [HU04-albumes-premios](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU04-albumes-premios.png) | [HU03-HU04-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU03-HU04-recorrido.mp4) |
| HU05 | [HU05-coleccionistas](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU05-coleccionistas.png) | [HU05-HU06-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU05-HU06-recorrido.mp4) |
| HU06 | [HU06-detalle-coleccionista](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU06-detalle-coleccionista.png) [HU06-coleccion](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU06-coleccion.png) | [HU05-HU06-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU05-HU06-recorrido.mp4) |
| HU07 | [HU07-formulario-vacio](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU07-formulario-vacio.png) [HU07-validaciones](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU07-validaciones.png) [HU07-formulario-completo](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU07-formulario-completo.png) [HU07-catalogo-con-album](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU07-catalogo-con-album.png) [HU07-album-creado-en-lista](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU07-album-creado-en-lista.png) | [HU07-guardar.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU07-guardar.mp4) |
| HU08 | [HU08-detalle-sin-tracks](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU08-detalle-sin-tracks.png) [HU08-formulario-vacio](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU08-formulario-vacio.png) [HU08-validaciones](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU08-validaciones.png) [HU08-duracion-invalida](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU08-duracion-invalida.png) [HU08-formulario-completo](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU08-formulario-completo.png) [HU08-detalle-con-track](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU08-detalle-con-track.png) | [HU08-recorrido.mp4](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/evidencias/sprint-2/videos/HU08-recorrido.mp4) |

![HU03 listado de artistas](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU03-artistas.png)
![HU04 detalle de artista](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU04-detalle-artista.png)
![HU07 formulario de crear álbum](https://raw.githubusercontent.com/AJDeLavalle/App-Vinilos-movil/develop/docs/evidencias/sprint-2/recorrido/HU07-formulario-completo.png)

## 5. Diseño arquitectónico: MVVM + Repository + Service Adapter

El diseño sigue las capas del Sprint 1 y se amplió a HU01 a HU08. Detalle en [Arquitectura del Sistema](Arquitectura-del-Sistema):

| Artefacto | Qué muestra |
|---|---|
| [Decisión de arquitectura](Arquitectura-del-Sistema#2-decisión-de-arquitectura-mvvm--repository--service-adapter) | Capas, patrones y clases responsables |
| [Diagrama de componentes](Arquitectura-del-Sistema#3-diagrama-de-componentes) | UI, ViewModels, repositorios, `MemoryCache`, adapters, Coil y BackVynils (Docker local y Heroku) |
| [Diagrama de paquetes](Arquitectura-del-Sistema#4-diagrama-de-paquetes) | Paquetes de `co.edu.uniandes.vinilos`, incluidos `ui.artists`, `ui.create`, `ui.tracks`, `ui.collectors` y `data.cache` |
| [Diagramas de clases](Arquitectura-del-Sistema#5-diagramas-de-clases) | Presentación, datos y dominio, con el flujo de cada HU |
| [Modelo de datos](Arquitectura-del-Sistema#6-modelo-de-datos) | Entidades de BackVynils y cuáles usa la app |

Cambios del sprint: un repositorio y un adapter por recurso (álbumes, artistas, coleccionistas), caché en memoria LRU con vencimiento (`data/cache/MemoryCache`), un solo `Retrofit` y `OkHttpClient`, y BackVynils en Heroku para el release.

## 6. Estrategia de pruebas

Resumen; el detalle está en [Estrategia de Pruebas — Sprint 2](Estrategia-de-Pruebas-—-Sprint-2).

| Tipo | Herramienta |
|---|---|
| Unitaria | JUnit, coroutines-test |
| Integración HTTP | MockWebServer |
| UI / E2E automatizada | Espresso y Compose UI Test (43 pruebas) |
| Exploratoria / recorrido manual | Las 8 HU en API 37, con video y capturas |
| Rendimiento / perfilamiento | `adb`, `dumpsys` y scripts del repositorio, en 3 emuladores |
| Análisis estático | Android Lint con `checkAllWarnings` |

Ambientes: emuladores API 22 (Pixel 2), API 29 (Pixel 4) y API 37 (Medium Phone); BackVynils local en Docker y en Heroku. Contra daños colaterales, la regresión completa corre en cada PR y en las tres APIs.

## 7. Inventario de pruebas

Inventario completo (precondición, acción, resultado esperado) en [Estrategia de Pruebas — Sprint 2, sección 3](Estrategia-de-Pruebas-—-Sprint-2#3-pruebas-e2e-automatizadas-por-historia). CP-01 a CP-11 son del Sprint 1.

| HU | Casos | Archivo de pruebas |
|---|---|---|
| HU01 | CP-01 a CP-04 | [`AlbumCatalogTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AlbumCatalogTest.kt) |
| HU02 | CP-05, CP-06, CP-10, CP-11 | [`AlbumDetailNavigationTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AlbumDetailNavigationTest.kt) |
| HU04 | CP-12 a CP-16 | [`ArtistDetailTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/ArtistDetailTest.kt) |
| HU03 | CP-17 a CP-20 | [`ArtistListTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/ArtistListTest.kt) |
| HU07 | CP-21 a CP-29, CP-37 | [`CreateAlbumTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/CreateAlbumTest.kt) |
| HU05, HU06 | CP-30 a CP-36 | [`CollectorTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/CollectorTest.kt) |
| HU08 | CP-38 a CP-43 | [`AssociateTrackUiTest`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AssociateTrackUiTest.kt) |

### 7.1 Resultados

| Verificación | Resultado |
|---|---|
| Espresso / Compose UI Test (43), integración de la pila | 43/43 en API 22 (Android 5.1.1), API 29 (Android 10) y API 37 (Android 17) |
| Espresso tras el PR [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) | 43/43 en API 29 |
| Pruebas unitarias | 100/100 |
| Lint (`checkAllWarnings`) | 0 advertencias (36 antes) |
| Recorrido manual de las 8 HU | API 37, con video y capturas |
| Espresso sobre el `develop` final, antes del release | 43/43 en API 37 |
| APK release contra Heroku | Sin cierres en API 22 y API 37 |

Resultados en el repositorio: [`docs/pruebas/sprint-2/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/pruebas/sprint-2).

## 8. Reporte de defectos

Cada defecto es un issue con la etiqueta `bug`. DEF-03 a DEF-06 los encontró el code review de la pila del Sprint 2; DEF-08, el perfilamiento.

| ID | HU | Severidad | Resultado observado | Issue | Estado |
|---|---|---|---|---|---|
| DEF-03 | HU07, HU08 | Alta | Guardar dos veces seguidas creaba el álbum o el track duplicado | [#69](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/69) | Corregido en [#68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |
| DEF-04 | HU08 | Media | Al asociar un track el detalle volvía arriba y el track nuevo quedaba fuera de la vista | [#70](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/70) | Corregido en [#68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |
| DEF-05 | HU08 | Baja | La duración aceptaba `999:59` | [#71](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/71) | Corregido en [#68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |
| DEF-06 | HU08 | Baja | Un 200 sin id se mostraba como error e invitaba a duplicar el track | [#72](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/72) | Corregido en [#68](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/68) |
| DEF-07 | Transversal | Crítica | El backend de Firebase respondía 500 o no respondía; el APK release quedaba sin datos | [#80](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/80) | Corregido en [#81](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/81) (Heroku) |
| DEF-08 | Transversal | Baja | Imágenes alojadas en Wikimedia responden 403 y se vuelven a pedir en cada visita (encontrado con el Network Inspector) | [#83](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/83) | Abierto: datos del backend |

Los defectos del Sprint 1 (DEF-01 y DEF-02) están en la [página del Sprint 1](Sprint-No.1-‐-Iteración-No.-1-de-Desarrollo#8-reporte-de-defectos).

## 9. Desempeño

| Documento | Contenido |
|---|---|
| [Micro‐optimizaciones — Sprint 2](Micro‐optimizaciones-—-Sprint-2) | Lint (36 a 0 advertencias), código Kotlin y Compose, R8 (8,2 MB a 1,7 MB), prácticas contra ANR ([#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76)) y de memoria ([#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78)) |
| [Reporte de Perfilamiento — Sprint 2](Reporte-de-Perfilamiento-—-Sprint-2) | Mediciones por HU en 3 emuladores |
| [Estrategia de Pruebas, sección 6](Estrategia-de-Pruebas-—-Sprint-2#6-análisis-de-desempeño) | Qué se mide y cómo |
| [`docs/desempeno/sprint-2/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/desempeno/sprint-2) | Datos crudos, línea base y reportes de Lint |

El perfilamiento se hizo en emuladores, no en dispositivos físicos (decisión del equipo); la fluidez medida solo sirve para comparar antes y después.

| Métrica (APK `perfil`) | API 22 | API 29 | API 37 |
|---|---|---|---|
| Memoria por HU | −33 % a −48 % (heap de Java) | −14 % a −24 % (PSS) | −13 % a −24 % (PSS) |
| Memoria tras 5 vueltas | 19,6 → 11,1 MB | 72,4 → 56,5 MB | 68,8 → 50,6 MB |
| Arranque en frío | 231 → 202 ms | 251 → 204 ms | 312 → 260 ms |

Además hay capturas del Android Studio Profiler (Live Telemetry y Network Inspector) en API 29 y 37.

## 10. Retrospectiva del Sprint 1

La retrospectiva del Sprint 1 está en [Retrospectiva del Sprint 1](Retrospectiva-del-Sprint-1-—-Iteración-No.-1).

## 11. Lista de verificación de entrega — Iteración 2

### Prácticas ágiles

| Criterio | Estado | Dónde está |
|---|---|---|
| Repositorio accesible | Cumple | [Repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| APK disponible | Cumple | [Release `v2.0-sprint2`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2) |
| Versión etiquetada como release | Cumple | [`v2.0-sprint2`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2) en `main` |
| GitFlow y código en `main` | Cumple | [Sección 3](#3-repositorio-y-gitflow); [PR #87](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/87) develop → main |
| Evidencia de reuniones de las semanas 5 y 6 | Cumple | [Sección 3, Actas](#actas) |
| Retrospectiva | Cumple | [Retrospectiva del Sprint 1](Retrospectiva-del-Sprint-1-—-Iteración-No.-1) |

### Documentación (wiki)

| Criterio | Estado | Dónde está |
|---|---|---|
| Diseño arquitectónico | Cumple | [Arquitectura del Sistema](Arquitectura-del-Sistema) |
| Estrategia de pruebas | Cumple | [Estrategia de Pruebas — Sprint 2](Estrategia-de-Pruebas-—-Sprint-2) |
| Reflexión de estimación de la iteración 1 | Cumple | [Retrospectiva del Sprint 1, secciones 3 y 5](Retrospectiva-del-Sprint-1-—-Iteración-No.-1) |
| Gráfica de velocidad de la iteración 1 | Cumple | [Retrospectiva del Sprint 1, sección 4](Retrospectiva-del-Sprint-1-—-Iteración-No.-1) |
| Detalle de micro-optimizaciones | Cumple | [Micro‐optimizaciones — Sprint 2](Micro‐optimizaciones-—-Sprint-2) |
| Reporte de perfilamiento | Cumple | [Reporte de Perfilamiento — Sprint 2](Reporte-de-Perfilamiento-—-Sprint-2) |

### Diseño y construcción

| Criterio | Estado | Dónde está |
|---|---|---|
| Diagramas de clases, paquetes y componentes para 5 HU | Cumple | [Componentes](Arquitectura-del-Sistema#3-diagrama-de-componentes), [paquetes](Arquitectura-del-Sistema#4-diagrama-de-paquetes), [clases](Arquitectura-del-Sistema#5-diagramas-de-clases) |
| Código coherente con el diseño | Cumple | Diagramas escritos a partir de `app/src/main/java/co/edu/uniandes/vinilos` (https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/app/src/main/java/co/edu/uniandes/vinilos) |
| MVVM + Repository + Service Adapter | Cumple | [Decisión de arquitectura](Arquitectura-del-Sistema#2-decisión-de-arquitectura-mvvm--repository--service-adapter) |
| Micro-optimizaciones | Cumple | [Micro‐optimizaciones — Sprint 2](Micro‐optimizaciones-—-Sprint-2) |
| Buenas prácticas de memoria | Cumple | [Sección 7 de micro-optimizaciones](Micro‐optimizaciones-—-Sprint-2#7-prácticas-de-memoria-pr-78) ([#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78)) |
| Buenas prácticas para evitar ANR | Cumple | [Sección 6 de micro-optimizaciones](Micro‐optimizaciones-—-Sprint-2#6-prácticas-contra-anr-pr-76) ([#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76)) |
| Consume la API REST | Cumple | [Endpoints](Arquitectura-del-Sistema#1-contexto) |
| README suficiente | Cumple | [README](https://github.com/AJDeLavalle/App-Vinilos-movil#readme) |

### Calidad

| Criterio | Estado | Dónde está |
|---|---|---|
| Estrategia clara | Cumple | [Estrategia de Pruebas — Sprint 2](Estrategia-de-Pruebas-—-Sprint-2) |
| Con los componentes esperados | Cumple | [Secciones 1 a 10](Estrategia-de-Pruebas-—-Sprint-2) |
| Con E2E de las HU de las iteraciones 1 y 2 | Cumple | [Tabla de CP por HU](Estrategia-de-Pruebas-—-Sprint-2#3-pruebas-e2e-automatizadas-por-historia) |
| Con análisis de desempeño | Cumple | [Sección 6](Estrategia-de-Pruebas-—-Sprint-2#6-análisis-de-desempeño) |
| 5 HU implementadas | Cumple | [Sección 4](#4-historias-de-usuario): HU01, HU02, HU03, HU04 y HU07 |
| Sin errores desde Android L | Cumple | 43/43 en API 22, 29 y 37 ([7.1](#71-resultados)) |
| Escenarios automatizados con Espresso | Cumple | [Sección 7](#7-inventario-de-pruebas) |
| Resultados de pruebas y perfilamiento en el repositorio | Cumple | [`docs/pruebas/sprint-2/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/pruebas/sprint-2), [`docs/desempeno/sprint-2/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/desempeno/sprint-2); defectos como issues (DEF-03 a DEF-08) |
| Errores reportados como issues | Cumple | [Sección 8](#8-reporte-de-defectos) |
