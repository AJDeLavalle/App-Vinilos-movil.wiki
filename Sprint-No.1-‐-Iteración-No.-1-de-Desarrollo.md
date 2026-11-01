# Sprint 1 — Iteración 1 | App Vinilos Móvil

> **Equipo:** Oozma Kappa — Grupo 01  
> **Producto:** Aplicación móvil nativa Android para Vinilos  
> **Tecnología:** Kotlin, Jetpack Compose, MVVM, Repository y Service Adapter  
> **Sprint Goal:** Permitir al visitante consultar el catálogo de álbumes y acceder a la información detallada de uno de ellos mediante una aplicación Android instalable.  
> **Estado de la entrega:** Entregado. Release [`v1.2-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.2-sprint1) sobre `main`.

## 1. Índice de la entrega

| Evidencia solicitada | Sección | Enlace o estado |
|---|---|---|
| APK listo para instalar | [APK](#2-apk-listo-para-instalar) | [Release `v1.2-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.2-sprint1) sobre `main` |
| Repositorio: README, tablero, labels, milestones, issues, Wiki y GitFlow | [Repositorio](#3-repositorio-y-gestión-ágil) | [Repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| Historias de usuario implementadas | [Historias de usuario](#4-historias-de-usuario-del-sprint) | HU01 y HU02 implementadas e integradas en `develop` y `main` |
| Diseño arquitectónico | [Arquitectura](#5-diseño-arquitectónico-mvvm--repository--service-adapter) | Diagramas de componentes, paquetes y clases en [Arquitectura del Sistema](Arquitectura-del-Sistema) |
| Estrategia de pruebas | [Estrategia](#6-estrategia-de-pruebas) | E2E manuales y E2E automatizadas con Espresso / Compose UI Test |
| Inventario de pruebas | [Inventario](#7-inventario-de-pruebas) | CP-01 a CP-11, todos pasan |
| Scripts / casos de prueba Espresso | [Inventario](#7-inventario-de-pruebas) | [`AlbumCatalogTest.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/main/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AlbumCatalogTest.kt), [`AlbumDetailNavigationTest.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/main/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AlbumDetailNavigationTest.kt) |
| Reporte de defectos | [Defectos](#8-reporte-de-defectos) | DEF-01 ([#52](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/52)) y DEF-02 ([#53](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/53)), ambos corregidos |
| Código por historias | [Trazabilidad](#9-trazabilidad-de-código-y-evidencias) | PRs #49, #50, #51, #54, #55 y #56 |
| Retrospectiva | [Retrospectiva](#10-retrospectiva-del-sprint-1) | Se entrega al inicio de la iteración 2 |

## 2. APK listo para instalar

| Campo | Registro |
|---|---|
| Versión / tag | [`v1.2-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.2-sprint1), sobre la rama `main` |
| APK descargable | `vinilos-v1.2-sprint1.apk`, adjunto en la release |
| Variante | `release`, firmada e instalable directamente |
| Backend | BackVynils desplegado en Firebase: `https://us-central1-vinilos-backend-app.cloudfunctions.net/api/`. No requiere levantar el backend local |
| Android mínimo / target SDK | minSdk 22 (Android 5.1 Lollipop) / targetSdk 37 |
| Validación | Emulador Android 17 (API 37): instala, abre sin cierre, carga el catálogo y el detalle de "Buscando América" con tracks y comentarios |
| Versiones anteriores | [`v1.1-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.1-sprint1) (pre-release, avance de la semana 1, debug con backend local) y [`v1.0-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.0-sprint1) |

**Instalación:** descargar el APK en el teléfono y abrirlo (permitir la instalación de orígenes desconocidos), o con `adb install vinilos-v1.2-sprint1.apk`.

**Compilación local:** clonar el repositorio, abrir la **raíz** en Android Studio y sincronizar Gradle. `./gradlew assembleRelease` genera el APK de entrega (backend en Firebase) y `./gradlew assembleDebug` el de desarrollo (BackVynils local en `http://10.0.2.2:3000/`). Detalle en el [README](https://github.com/AJDeLavalle/App-Vinilos-movil#readme).

## 3. Repositorio y gestión ágil

| Elemento | Enlace | Evidencia |
|---|---|---|
| Repositorio | [Código fuente](https://github.com/AJDeLavalle/App-Vinilos-movil) | Proyecto Android en Kotlin en la raíz del repositorio |
| README | [README](https://github.com/AJDeLavalle/App-Vinilos-movil#readme) | Requisitos, instalación, configuración del backend, compilación, pruebas, arquitectura y APK |
| Tablero | [Projects](https://github.com/AJDeLavalle/App-Vinilos-movil/projects) | Issues de las 3 iteraciones con responsables |
| Labels | [Labels](https://github.com/AJDeLavalle/App-Vinilos-movil/labels) | `HU01`–`HU08`, `diseño`, `implementación`, `integración`, `pruebas`, `documentación`, `transversal`, `bug` |
| Milestones | [Milestones](https://github.com/AJDeLavalle/App-Vinilos-movil/milestones) | Sprint 1, Sprint 2 y Sprint 3 |
| Issues | [Issues](https://github.com/AJDeLavalle/App-Vinilos-movil/issues) | T01–T30 asignados; defectos #52 y #53 |
| Pull requests | [Pull requests](https://github.com/AJDeLavalle/App-Vinilos-movil/pulls?q=is%3Apr) | Integración en `develop` con *squash and merge* |

### GitFlow

- `main`: versiones entregadas, etiquetadas como release.
- `develop`: integración. Cada cambio entra por PR con *squash and merge*.
- `feature/*`: una rama por tarea o historia (`feature/HU01-catalogo-albumes`, `feature/HU02-detalle-album`, `feature/T09-comentarios-album`, `feature/T11-reporte-defectos`, `feature/minsdk-22`, `feature/url-produccion`).
- Al cierre de la iteración, `develop` se integra en `main` por PR y se etiqueta la release.

**Cadencia:** reuniones lunes y viernes a las 7:00 p. m. (UTC−5). Actas en [Seguimiento y Control](Seguimiento-y-Control#dailies--reuniones); todas las del Sprint 1 en [un solo PDF](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_3_y_4.pdf).

## 4. Historias de usuario del sprint

| HU | Descripción | Puntos | Estado |
|---|---|---:|---|
| HU01 | Como visitante, quiero consultar el catálogo de álbumes para explorar los registros disponibles | 3 | Implementada (PR #49) y probada (CP-01 a CP-04, CP-08, CP-09) |
| HU02 | Como visitante, quiero consultar el detalle de un álbum para conocer sus datos asociados | 3 | Implementada (PRs #50 y #51) y probada (CP-05 a CP-07, CP-10, CP-11) |

### HU01 — Catálogo de álbumes

**Escenario principal:** dado que el backend responde con álbumes, cuando el visitante abre la sección Álbumes, entonces ve una lista con portada, nombre, artista y año, y puede seleccionar un álbum.

**Escenarios alternos:** lista vacía → mensaje de estado vacío; backend inaccesible → mensaje de error con botón Reintentar; respuesta lenta → indicador de carga; portada ausente o inválida → imagen por defecto.

### HU02 — Detalle de álbum

**Escenario principal:** dado un álbum del catálogo, cuando el visitante lo selecciona, entonces ve su portada, nombre, artista, año, género, sello, descripción, tracks y comentarios con calificación.

**Escenarios alternos:** álbum inexistente → mensaje controlado; error de red → Reintentar; álbum sin comentarios → mensaje "sin comentarios"; Atrás (sistema o barra) → regreso al catálogo.

## 5. Diseño arquitectónico: MVVM + Repository + Service Adapter

El diseño implementado en el Sprint 1 está documentado en [Arquitectura del Sistema](Arquitectura-del-Sistema):

| Artefacto | Qué muestra |
|---|---|
| [Decisión de arquitectura](Arquitectura-del-Sistema#2-decisión-de-arquitectura-mvvm--repository--service-adapter) | Capas, patrones y clases responsables de cada una |
| [Diagrama de componentes](Arquitectura-del-Sistema#3-diagrama-de-componentes) | UI, ViewModels, Repository, Service Adapter, librerías y BackVynils |
| [Diagrama de paquetes](Arquitectura-del-Sistema#4-diagrama-de-paquetes) | Paquetes de `co.edu.uniandes.vinilos` y sus dependencias |
| [Diagrama de clases](Arquitectura-del-Sistema#5-diagrama-de-clases-hu01-y-hu02) | Clases de HU01 y HU02, con el flujo de cada historia |
| [Modelo de datos](Arquitectura-del-Sistema#6-modelo-de-datos) | Entidades de BackVynils y cuáles usa la app |
| [Decisiones y alternativas](Arquitectura-del-Sistema#7-decisiones-y-alternativas-descartadas) | Compose, StateFlow, Retrofit, inyección manual, minSdk y permisos |

| Capa / patrón | Clases |
|---|---|
| View (Compose) | `AlbumListScreen`, `AlbumDetailScreen`, `VinilosApp` (navegación) |
| ViewModel | `AlbumListViewModel`, `AlbumDetailViewModel` (estado `StateFlow`: carga, contenido, vacío, error) |
| Repository | `AlbumRepository` (interfaz) y `AlbumRepositoryImpl` |
| Service Adapter | `AlbumServiceAdapter` (DTO de BackVynils → modelo de dominio) sobre `AlbumApiService` (Retrofit) |
| Model | `Album`, `Track`, `Performer`, `Comment` |

## 6. Estrategia de pruebas

### 6.1 Objetivo y alcance

Verificar que HU01 y HU02 cumplen sus escenarios principales y alternos en la app Android, con pruebas **E2E automatizadas** (sobre la interfaz, con APIs de automatización) y **E2E manuales** (sobre el APK instalado y el backend real). Fuera de alcance en esta iteración: pruebas de desempeño, accesibilidad y reconocimiento aleatorio (planeadas para los Sprints 2 y 3: T20, T28 y T29).

### 6.2 Niveles y tipos de prueba

| Tipo | Qué cubre | Herramienta | Datos | Responsable |
|---|---|---|---|---|
| E2E automatizada | Flujos de HU01 y HU02 sobre la UI real: catálogo, estados vacío / error / carga, detalle, comentarios y navegación atrás | Espresso (`pressBack`) y Compose UI Test (`createAndroidComposeRule`), que corre sobre la infraestructura de Espresso | `FakeAlbumRepository`: datos deterministas y errores controlados, sin depender de la red | Leonardo Mora y Antonio De Lavalle |
| E2E manual | Instalación del APK, arranque, catálogo y detalle contra BackVynils real, rotación | APK en emulador y dispositivo físico | BackVynils local (Docker) y desplegado (Firebase) | Diego Montoya y Juan Diego Trujillo |
| Unitaria (apoyo) | ViewModels y mapeo del Service Adapter | JUnit, coroutines-test, MockWebServer | Fakes y respuestas HTTP simuladas | Equipo de desarrollo |

La UI está construida con Jetpack Compose. Espresso por sí solo no ve los nodos de Compose, por eso las aserciones usan Compose UI Test (`onNodeWithTag`, `onNodeWithText`) y las acciones del sistema, como el botón Atrás, usan Espresso. Ambas librerías corren en el mismo runner instrumentado (`AndroidJUnitRunner`).

### 6.3 Ambientes

| Ambiente | Detalle |
|---|---|
| Emulador | Android 17 (API 37), `sdk_gphone64_x86_64` |
| Dispositivo físico | vivo V2205, Android 14 |
| Backend | BackVynils local en Docker (`http://10.0.2.2:3000/`, build debug) y BackVynils en Firebase (build release) |
| Herramientas | Android Studio, JDK 17, Gradle wrapper del repositorio |

### 6.4 Criterios de entrada y salida

- **Entrada:** la HU está integrada en `develop` por PR y compila.
- **Salida:** 100 % de los casos E2E automatizados pasan, los casos manuales pasan en al menos un emulador y un dispositivo físico, y no hay defectos bloqueantes ni altos abiertos.

### 6.5 Ejecución

```bash
./gradlew testDebugUnitTest            # unitarias
./gradlew connectedDebugAndroidTest    # E2E automatizadas (requiere emulador o dispositivo)
```

Reportes: `app/build/reports/tests/testDebugUnitTest/index.html` y `app/build/reports/androidTests/connected/debug/index.html`.

### 6.6 Reporte de defectos

Cada defecto se registra como issue con la etiqueta `bug` y la HU afectada, y se documenta en [`docs/pruebas/sprint-1/defectos.md`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/main/docs/pruebas/sprint-1/defectos.md) con versión, ambiente, pasos, resultado esperado / observado, evidencia, severidad, corrección y re-prueba.

## 7. Inventario de pruebas

| Caso | HU | Precondición | Acción | Resultado esperado | Tipo | Prueba | Estado |
|---|---|---|---|---|---|---|---|
| CP-01 | HU01 | API con álbumes | Abrir catálogo | Lista con nombre, artista y año | E2E automatizada | `cp01_conAlbumes_muestraListaConNombreYArtista` | ✅ Pasa |
| CP-02 | HU01 | API sin álbumes | Abrir catálogo | Mensaje de lista vacía | E2E automatizada | `cp02_sinAlbumes_muestraEstadoVacio` | ✅ Pasa |
| CP-03 | HU01 | API inaccesible | Abrir catálogo y pulsar Reintentar | Error y luego la lista | E2E automatizada | `cp03_apiInaccesible_muestraError_yReintentarCargaLaLista` | ✅ Pasa |
| CP-04 | HU01 | Respuesta demorada | Abrir catálogo | Indicador de carga | E2E automatizada | `cp04_respuestaDemorada_muestraIndicadorDeCarga` | ✅ Pasa |
| CP-05 | HU02 | Álbum disponible | Seleccionar álbum | Detalle del mismo álbum | E2E automatizada | `cp05_seleccionarAlbum_muestraDetalleDelMismoAlbum` | ✅ Pasa |
| CP-06 | HU02 | Detalle visible | Botón Atrás del sistema | Regreso al catálogo | E2E automatizada | `cp06_botonAtrasDelSistema_regresaAlCatalogo` | ✅ Pasa |
| CP-07 | HU02 | ID de álbum inexistente | Consultar el detalle | Error controlado (404 → "álbum no encontrado") | Integración (MockWebServer) | `getAlbum_404_lanzaAlbumNotFound`, `idInexistente_estadoErrorNotFound` | ✅ Pasa |
| CP-08 | HU01, HU02 | Catálogo / detalle abiertos | Rotar el dispositivo | Estado coherente | E2E manual | — | ✅ Pasa |
| CP-09 | HU01, HU02 | APK instalado | Abrir la app | Abre sin cierre y carga el catálogo | E2E manual | — | ✅ Pasa |
| CP-10 | HU01, HU02 | Datos de prueba | Catálogo → detalle → flecha de la barra | Flujo completo | E2E automatizada | `cp10_flujoCatalogoDetalleVolver_conBotonDeLaBarra` | ✅ Pasa |
| CP-11 | HU02 | Álbum con y sin comentarios | Abrir detalle | Comentarios con calificación o mensaje de vacío | E2E automatizada | `cp11_detalleMuestraComentarios_oMensajeSiNoHay` | ✅ Pasa |

Además, `detalleConErrorDeRed_muestraReintentar_yRecupera` (E2E) verifica el error de red en el detalle y su recuperación, y `barraInferior_pestanaArtistas_yRegresoAAlbumes` la navegación de la barra inferior.

### 7.1 Resultados

| Fecha | Ambiente | Unitarias | E2E automatizadas | E2E manuales |
|---|---|---|---|---|
| 2026-10-25 | Emulador Android 17 (API 37), BackVynils en Docker | 15/15 | 11/11 | CP-08 y CP-09 pasan |
| 2026-11-01 | Dispositivo físico vivo V2205, Android 14 | 15/15 | 11/11 | — |
| 2026-11-01 | Emulador Android 17 (API 37), instalación limpia | 15/15 | 11/11 | CP-09 con el APK release contra Firebase: pasa |

## 8. Reporte de defectos

| ID | HU / Caso | Severidad | Resultado observado | Issue | Estado |
|---|---|---|---|---|---|
| DEF-01 | HU02 / CP-05, CP-10, CP-11 | Bloqueante | La app se cerraba al abrir el detalle de "Buscando América": un track y un comentario con el mismo id repetían la clave de la `LazyColumn` | [#52](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/52) | Corregido en [PR #51](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/51); re-probado 11/11 |
| DEF-02 | HU01, HU02 / CP-01, CP-09 | Alta | En Android 17 (API 37) la app no llegaba al backend local en `10.0.2.2`: falta el permiso `ACCESS_LOCAL_NETWORK` | [#53](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/53) | Corregido en [PR #51](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/51) (solo debug); re-probado |

Hallazgos adicionales, corregidos en [PR #56](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/56): el APK `release` se cerraba al abrir por la optimización R8, y en una instalación limpia en API 37 las pruebas instrumentadas fallaban porque el diálogo del permiso de red local tapaba la pantalla.

Reporte completo con ambiente, pasos, logcat y capturas: [`docs/pruebas/sprint-1/defectos.md`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/main/docs/pruebas/sprint-1/defectos.md).

## 9. Trazabilidad de código y evidencias

| HU | Modelo / Repository / ViewModel | Pantalla | Pruebas | PR |
|---|---|---|---|---|
| HU01 | `Album`, `AlbumRepository`, `AlbumServiceAdapter`, `AlbumListViewModel` | `AlbumListScreen` | CP-01 a CP-04, CP-08, CP-09 | [#49](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/49) |
| HU02 | `Album`, `Track`, `Comment`, `AlbumDetailViewModel` | `AlbumDetailScreen` | CP-05 a CP-07, CP-10, CP-11 | [#50](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/50), [#51](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/51) |
| Transversal | Configuración de build, minSdk, URL por ambiente | — | Unitarias e instrumentadas | [#55](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/55), [#56](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/56) |
| Pruebas | Reporte de defectos | — | — | [#54](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/54) |

### Definición de Terminado (DoD)

- [x] Criterios de aceptación de HU01 y HU02 satisfechos.
- [x] Kotlin compilable, UI nativa y navegación funcional.
- [x] MVVM, Repository y Service Adapter aplicados y documentados.
- [x] Pruebas unitarias y E2E automatizadas ejecutadas con éxito.
- [x] PRs integrados en `develop` con *squash and merge*.
- [x] Sin defectos bloqueantes abiertos.
- [x] README, arquitectura, pruebas y Wiki actualizados.
- [x] APK instalable publicado en la release.

## 10. Retrospectiva del Sprint 1

La retrospectiva del Sprint 1 se realiza y entrega al inicio de la iteración 2, como indica el enunciado. La retrospectiva del Inception está en [Retrospectiva Sprint No. 0](Retrospectiva-Sprint-No.-0--‐-Inception).

## 11. Lista de verificación de entrega — Iteración 1

- [x] APK descargable e instalable desde la release.
- [x] Release etiquetada sobre `main`.
- [x] README con instrucciones de compilación, instalación y ejecución.
- [x] Tablero, issues con responsables, labels y milestones.
- [x] Wiki del Sprint 1 enlazada desde Home.
- [x] GitFlow evidenciado con PRs a `develop` y `main`.
- [x] HU01 y HU02 implementadas e integradas.
- [x] Diagramas de componentes, paquetes y clases coherentes con el código.
- [x] Estrategia, inventario y scripts de prueba versionados.
- [x] Pruebas E2E ejecutadas con resultados y defectos reportados como issues.
- [x] Actas de reunión de las semanas 3 y 4 ([evidencia](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_3_y_4.pdf)).
