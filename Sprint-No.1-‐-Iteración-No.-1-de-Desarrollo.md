# Sprint 1 — Iteración 1 | App Vinilos Móvil

> **Equipo:** Oozma Kappa — Grupo 01  
> **Producto:** Aplicación móvil nativa Android para Vinilos  
> **Tecnología:** Kotlin, Android Jetpack, MVVM, Repository y Service Adapter  
> **Sprint Goal:** Permitir al visitante consultar el catálogo de álbumes y acceder a la información detallada de uno de ellos mediante una aplicación Android instalable.  
> **Estado de la entrega:** En verificación. Las evidencias pendientes no equivalen a funcionalidades completadas.

## 1. Índice de la entrega

| Evidencia solicitada | Sección | Enlace o estado |
|---|---|---|
| APK listo para instalar | [Entrega de APK](#2-apk-listo-para-instalar) | [Release `v1.0-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.0-sprint1): instalado y verificado en emulador API 37 |
| Repositorio, README, tablero, labels, milestones, issues, Wiki y GitFlow | [Gestión del repositorio](#3-repositorio-y-gestión-ágil) | [Repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| Historias de usuario implementadas | [Historias de usuario](#4-historias-de-usuario-del-sprint) | HU01 y HU02: validar implementación |
| Diseño arquitectónico | [Arquitectura](#5-diseño-arquitectónico-mvvm--repository--service-adapter) | Implementado; diagramas de componentes, paquetes y clases en [Arquitectura del Sistema](Arquitectura-del-Sistema) |
| Estrategia de pruebas | [Estrategia](#6-estrategia-de-pruebas) | Plan definido y ejecutado el 2026-10-25 |
| Inventario de pruebas | [Inventario](#7-inventario-de-pruebas-y-casos-espresso) | CP-01 a CP-11 ejecutados (ver sección 7) |
| Scripts / casos de prueba Espresso | [Casos E2E](#7-inventario-de-pruebas-y-casos-espresso) | [`AlbumCatalogTest.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/Vinilos/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AlbumCatalogTest.kt), [`AlbumDetailNavigationTest.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/Vinilos/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AlbumDetailNavigationTest.kt) |
| Reporte de defectos | [Defectos](#8-reporte-de-defectos) | 2 defectos: DEF-01 corregido, DEF-02 abierto ([PR #54](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/54)) |
| Código por historias | [Trazabilidad](#9-trazabilidad-de-código-y-evidencias) | Enlazar commits/PR reales |
| Retrospectiva | [Retrospectiva](#10-retrospectiva-del-sprint-1) | Completar después de ceremonia |

## 2. APK listo para instalar

**Artefacto esperado:** APK del Sprint 1, construido a partir de un commit identificable de Sprint 1. Publicar el APK como *asset* de una [GitHub Release](https://github.com/AJDeLavalle/App-Vinilos-movil/releases), no como un enlace local del equipo.

| Campo | Registro |
|---|---|
| Versión / tag | [`v1.1-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.1-sprint1) (pre-release, avance de la semana 1) |
| APK descargable | [`vinilos-v1.1-sprint1.apk`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/download/v1.1-sprint1/vinilos-v1.1-sprint1.apk) (11,8 MB) |
| Commit fuente | [`0e5bce3`](https://github.com/AJDeLavalle/App-Vinilos-movil/commit/0e5bce33d4d84bda7a8c7f6be81050989bd6bbb6) (rama `develop`, incluye PRs #51, #54 y #55) |
| Fecha de compilación | 2026-10-25 |
| Variante | `debug`, URL base `http://10.0.2.2:3000/` (BackVynils local) |
| Android mínimo / target SDK | minSdk 22 (Android 5.1) / targetSdk 37 |
| Dispositivo/emulador de validación | Emulador `sdk_gphone64_x86_64`, Android 17 (API 37), BackVynils en Docker |
| Resultado de instalación y apertura | Se instala con `adb install` y abre sin cierre. Tras aceptar el permiso de red local, el catálogo y el detalle de "Buscando América" cargan con `200 OK` (DEF-02 corregido) |
| Versión anterior | [`v1.0-sprint1`](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.0-sprint1): minSdk 26, sin la corrección de DEF-02 |

La versión de entrega final del Sprint 1 se etiquetará sobre `main` al cierre de la iteración.

**Procedimiento reproducible:** clonar el repositorio, abrir la **raíz** en Android Studio y sincronizar Gradle. Desde la raíz, ejecutar `./gradlew assembleDebug` (en Windows: `gradlew.bat assembleDebug`); el APK queda en `app/build/outputs/apk/debug/app-debug.apk`. Para instalarlo: `adb install app/build/outputs/apk/debug/app-debug.apk`. Versiones de JDK, AGP y SDK en el [README](https://github.com/AJDeLavalle/App-Vinilos-movil#readme).

## 3. Repositorio y gestión ágil

| Elemento | Enlace | Evidencia que debe comprobarse |
|---|---|---|
| Repositorio | [Código fuente](https://github.com/AJDeLavalle/App-Vinilos-movil) | Kotlin, Gradle y módulos Android |
| README | [README](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/main/README.md) | Objetivo, requisitos, instalación, configuración de API, pruebas y APK |
| Tablero | [Projects](https://github.com/AJDeLavalle/App-Vinilos-movil/projects) | Tareas de Sprint 1 con estados reales |
| Labels | [Labels](https://github.com/AJDeLavalle/App-Vinilos-movil/labels) | `HU01`, `HU02`, `pruebas`, `documentación`, `integración`, `defecto` |
| Milestones | [Milestones](https://github.com/AJDeLavalle/App-Vinilos-movil/milestones) | Milestone de Sprint 1 y progreso |
| Issues | [Issues](https://github.com/AJDeLavalle/App-Vinilos-movil/issues) | T01–T12, responsables, fechas, criterios y vínculos |
| Wiki | [Wiki](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki) | Sprint 0, Sprint 1, arquitectura, pruebas y retrospectivas |
| Pull requests | [Pull requests](https://github.com/AJDeLavalle/App-Vinilos-movil/pulls) | Revisión, pruebas y relación con issues |
| Actions | [Actions](https://github.com/AJDeLavalle/App-Vinilos-movil/actions) | Compilación y pruebas automatizadas si están configuradas |

### Flujo GitFlow adaptado

`main` (estable) ← PR de `develop` (integración) ← `feature/HU01-catalogo-albumes`, `feature/HU02-detalle-album`, `test/espresso-albumes`.

Si el repositorio no dispone de `develop`, registrar la adaptación real en vez de declarar que GitFlow ya está implementado. Exigir PR revisado, checks y enlace al issue antes de fusionar. Convención sugerida: `feat(HU01): implementar catálogo de álbumes`.

### Plan de trabajo de Sprint 1 (tomado de Sprint 0)

| Tarea | Alcance | Responsable registrado en la planeación | Evidencia requerida |
|---|---|---|---|
| T01 | Proyecto Android, paquetes y dependencias | Leonardo (`Augustomoras`) | Commit de configuración |
| T02 | Cliente HTTP y conexión backend | Diego (`diegomotoca`) | Adapter y prueba de API |
| T03 | Navegación base | Juan Diego (`juan-trumo`) | Navegación demostrable |
| T04 | Documento de arquitectura | Antonio (`AJDeLavalle`) | Diagrama y decisiones |
| T05 | Estrategia de pruebas | Leonardo | Plan y matriz de pruebas |
| T06 | Pantallas de álbumes | Antonio | Capturas comparadas con Figma |
| T07 | Modelo, Repository y ViewModel | Diego | Clases y pruebas unitarias |
| T08 | Catálogo de álbumes | Juan Diego | HU01 y pruebas |
| T09 | Detalle de álbum | Antonio | HU02 y pruebas |
| T10 | Navegación, carga y errores | Diego | Casos alternos probados |
| T11 | Pruebas Espresso HU01/HU02 | Leonardo y Juan Diego | Código y resultados instrumentados |
| T12 | APK y configuración | Leonardo | Release, README y captura de instalación |

> Las asignaciones provienen de la planeación Inception; verificar los usuarios definitivos de los issues y los cambios acordados en Sprint Planning. La Wiki original contiene una variante tipográfica del usuario de Juan Diego en la tabla de tareas.

**Cadencia documentada:** lunes y viernes, 7:00 p. m. (UTC−5). Mantener acta breve de objetivo, avance, impedimentos, decisiones y responsables. Flujo sugerido del tablero: `TO-DO → Diseño → Implementación → Integración → Pruebas → Done`.

## 4. Historias de usuario del sprint

| HU | Descripción | Puntos preliminares | Estado verificable |
|---|---|---:|---|
| HU01 | Como visitante, quiero consultar el catálogo de álbumes para explorar los registros disponibles | 3 | **PENDIENTE: validar en app y PR** |
| HU02 | Como visitante, quiero consultar el detalle de un álbum para conocer sus datos asociados | 3 | **PENDIENTE: validar en app y PR** |

**Total planificado: 6 puntos**, sujetos a validación de Planning Poker. No declarar velocidad real hasta que las historias cumplan la Definición de Terminado.

### HU01 — Catálogo de álbumes

**Escenario feliz (Given/When/Then):** Dado que el backend responde con álbumes, cuando el visitante abre la sección Álbumes, entonces ve una lista con portada, nombre y artista, y puede seleccionar un álbum.

**Escenarios alternos:** API devuelve lista vacía → mostrar estado vacío; API no responde → mensaje de error y reintento; respuesta lenta → indicador de carga; imágenes ausentes → placeholder. **Evidencia:** captura, grabación y prueba E2E con aserciones sobre elementos visibles.

### HU02 — Detalle de álbum

**Escenario feliz:** Dado un álbum disponible en el catálogo, cuando el visitante lo selecciona, entonces navega a su detalle y ve los datos definidos en el diseño (por ejemplo portada, título, artista, año, género y tracks si el servicio los suministra).

**Escenarios alternos:** identificador inexistente → mensaje controlado; error de red → opción de reintento; navegación atrás → retorno al catálogo conservando el estado razonablemente. **Evidencia:** prueba E2E de catálogo → detalle → volver.

## 5. Diseño arquitectónico: MVVM + Repository + Service Adapter

La arquitectura se fundamenta en [Android Developers — Guía de arquitectura](https://developer.android.com/topic/architecture?hl=es-419): separación de responsabilidades, capas UI/datos, fuente única de verdad y flujo unidireccional de estado.

El diseño implementado en el Sprint 1 (HU01 y HU02) está documentado en [Arquitectura del Sistema](Arquitectura-del-Sistema):

| Artefacto | Qué muestra |
|---|---|
| [Decisión de arquitectura](Arquitectura-del-Sistema#2-decisión-de-arquitectura-mvvm--repository--service-adapter) | Capas, patrones y clases responsables de cada una |
| [Diagrama de componentes](Arquitectura-del-Sistema#3-diagrama-de-componentes) | UI, ViewModels, Repository, Service Adapter, librerías y BackVynils |
| [Diagrama de paquetes](Arquitectura-del-Sistema#4-diagrama-de-paquetes) | Paquetes de `co.edu.uniandes.vinilos` y sus dependencias |
| [Diagrama de clases](Arquitectura-del-Sistema#5-diagrama-de-clases-hu01-y-hu02) | Clases de HU01 y HU02, con el flujo de cada historia |
| [Modelo de datos](Arquitectura-del-Sistema#6-modelo-de-datos) | Entidades de BackVynils y cuáles usa ya la app |
| [Decisiones y alternativas](Arquitectura-del-Sistema#7-decisiones-y-alternativas-descartadas) | Compose, StateFlow, Retrofit, inyección manual, minSdk y permisos |

| Capa/patrón | Responsabilidad | Ejemplo esperado | Verificación |
|---|---|---|---|
| Model | Datos de dominio independientes de UI | `Album`, `AlbumDetail` | Modelos Kotlin |
| View | Renderizar estado y eventos de usuario | Composables o Fragments/XML | Capturas y código |
| ViewModel (Jetpack) | Estado, eventos, coordinación | `AlbumListViewModel`, `AlbumDetailViewModel` | Tests unitarios |
| Repository | Abstraer origen y centralizar datos | `AlbumRepository` | Interface y fake de pruebas |
| Service Adapter | Adaptar contratos HTTP/DTO a modelos | `AlbumServiceAdapter` | Tests de mapeo y errores |
| Navigation (Jetpack) | Destinos catálogo/detalle | `NavHost` o Navigation Component | Prueba de navegación |
| Lifecycle | Observar estado sin fugas | `collectAsStateWithLifecycle` o `repeatOnLifecycle` | Rotación / recreación |
| Coroutines / Flow | Asincronía y estado reactivo | `suspend`, `StateFlow` | Tests de estado |

**Decisión de interfaz:** usar **Jetpack Compose** si es compatible con el proyecto existente; si la base ya utiliza XML/Fragments, conservarla y usar `RecyclerView`, `ViewBinding`, `ViewModel` y `Navigation`. No migrar por obligación sin evaluar costo y alcance.

**Contrato propuesto:** `GET /albums` para listado y `GET /albums/{id}` para detalle, **sujeto a verificación** contra el backend de referencia [BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils). No codificar URL, rutas ni campos sin validar el contrato real.

**Gestión de errores:** definir estado sellado (`Loading`, `Success`, `Empty`, `Error`), no ejecutar llamadas HTTP desde Activity/Composable, inyectar Repository en ViewModel y utilizar DTO separados de modelos UI cuando aplique. Proteger el estado ante rotación y retorno desde detalle.

### Estructura de paquetes

La estructura real del código y sus dependencias está en el [diagrama de paquetes](Arquitectura-del-Sistema#4-diagrama-de-paquetes).

## 6. Estrategia de pruebas

**Objetivo:** demostrar funcionamiento, calidad y trazabilidad de HU01 y HU02 en Android nativo. Usar pruebas unitarias para lógica y mapeos; instrumentadas Espresso para interacción real; integración para HTTP/Repository; pruebas exploratorias para estados alternos.

| Nivel | Herramienta propuesta | Cobertura | Condición de salida |
|---|---|---|---|
| Unitaria | JUnit, coroutines-test, fake Repository | ViewModel, DTO, estados | Sin fallas |
| Integración | MockWebServer o servidor controlado | HTTP, serialización, errores | Respuestas esperadas |
| E2E UI | Espresso para Views; Compose UI Test para Compose | HU01, HU02, navegación | Casos críticos exitosos |
| Exploratoria | Emulador/dispositivo | Conectividad, rotación, accesibilidad básica | Sin bloqueantes |
| Instalación | APK en dispositivo | Instalación y arranque | Sin fallas |

**Nota técnica:** Espresso interactúa con vistas Android tradicionales; si la UI se construye en Jetpack Compose, usar `androidx.compose.ui.test` para los nodos Compose, o una estrategia híbrida cuando existan Views y Compose. Evitar afirmar que Espresso por sí solo prueba semánticas Compose.

**Entorno a documentar:** versión Android Studio, JDK, Gradle, AGP, SDK, API del emulador, conectividad backend, datos semilla y commit probado. Usar respuestas deterministas o un backend controlado para que E2E sea repetible.

**Comandos orientativos (desde el módulo Android real):**

```bash
./gradlew testDebugUnitTest
./gradlew connectedDebugAndroidTest
./gradlew assembleDebug
```

En Windows PowerShell sustituir `./gradlew` por `./gradlew.bat` si corresponde. Adjuntar reportes Gradle de `build/reports/tests/` y `build/reports/androidTests/` según la estructura real.

## 7. Inventario de pruebas y casos Espresso

| Caso | HU | Precondición | Acción | Resultado esperado | Tipo | Estado |
|---|---|---|---|---|---|---|
| CP-01 | HU01 | API con álbumes | Abrir catálogo | Lista visible | E2E | ✅ Pasa |
| CP-02 | HU01 | API sin álbumes | Abrir catálogo | Mensaje de lista vacía | UI/integración | ✅ Pasa |
| CP-03 | HU01 | API inaccesible | Abrir catálogo | Error y reintento | UI/integración | ✅ Pasa |
| CP-04 | HU01 | Respuesta demorada | Abrir catálogo | Indicador de carga | UI | ✅ Pasa |
| CP-05 | HU02 | Álbum disponible | Seleccionar elemento | Detalle del mismo álbum | E2E | ✅ Pasa (falló en `e388182` por DEF-01) |
| CP-06 | HU02 | Detalle visible | Pulsar Atrás | Retorno al catálogo | E2E | ✅ Pasa |
| CP-07 | HU02 | ID no existente | Consultar detalle | Error controlado | Integración | ✅ Pasa |
| CP-08 | Ambas | Catálogo/detalle abiertos | Rotar dispositivo | Estado coherente | Instrumentada | ✅ Pasa (manual) |
| CP-09 | Ambas | APK instalada | Iniciar aplicación | Abre sin crash | Smoke | ✅ Pasa (manual; ver DEF-02) |
| CP-10 | Ambas | Datos reales o fixture | Completar catálogo → detalle → volver | Flujo integral correcto | E2E | ✅ Pasa (falló en `e388182` por DEF-01) |
| CP-11 | HU02 | Álbum con tracks y comentarios / sin comentarios | Abrir detalle | Comentarios con calificación o mensaje de vacío | E2E | ✅ Pasa (falló en `e388182` por DEF-01) |

**Ejecución del 2026-10-25** en emulador Android 17 (API 37): `./gradlew testDebugUnitTest` 15/15 y `./gradlew connectedDebugAndroidTest` 11/11. CP-08 y CP-09 se ejecutaron manualmente con BackVynils en Docker. Detalle y capturas en el [reporte de defectos](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-1/defectos.md).

### Ejemplo de caso Espresso para UI basada en Views

> Plantilla ilustrativa: sustituir identificadores `R.id.*`, clase de Activity y textos por los reales. **No equivale a prueba implementada ni ejecutada**.

```kotlin
@RunWith(AndroidJUnit4::class)
class AlbumNavigationTest {
    @get:Rule
    val activityRule = ActivityScenarioRule(MainActivity::class.java)

    @Test
    fun alSeleccionarAlbum_muestraDetalle_yPermiteRegresar() {
        onView(withId(R.id.album_list)).check(matches(isDisplayed()))
        onView(withId(R.id.album_list))
            .perform(RecyclerViewActions.actionOnItemAtPosition<RecyclerView.ViewHolder>(0, click()))
        onView(withId(R.id.album_detail_title)).check(matches(isDisplayed()))
        pressBack()
        onView(withId(R.id.album_list)).check(matches(isDisplayed()))
    }
}
```

**Requisitos para ejecutar este ejemplo:** dependencias AndroidX Test, Espresso y espresso-contrib; lista cargada con datos controlados; identificadores reales; sincronización adecuada con tareas asíncronas. Para Compose, escribir una prueba con `createAndroidComposeRule` y `onNodeWithTag`.

**Ubicación de artefactos sugerida:** `app/src/androidTest/.../AlbumNavigationTest.kt`, `docs/pruebas/sprint-1/estrategia.md`, `docs/pruebas/sprint-1/casos.md`, `docs/pruebas/sprint-1/resultados.md` y `docs/pruebas/sprint-1/defectos.md`. Enlazar las rutas reales cuando existan.

## 8. Reporte de defectos

| ID | HU / Caso | Severidad | Pasos para reproducir | Resultado esperado / observado | Issue | Estado |
|---|---|---|---|---|---|---|
| DEF-01 | HU02 / CP-05, CP-10, CP-11 | Bloqueante | Abrir el detalle de "Buscando América" (track y comentario con id 100) | Esperado: detalle con tracks y comentarios / Observado: la app se cierra (`IllegalArgumentException: Key ... was already used` en la `LazyColumn`) | [#52](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/52) | Corregido en [PR #51](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/51) (`f89f3af`), re-probado 11/11 |
| DEF-02 | HU01, HU02 / CP-01, CP-09 | Alta | Instalar `vinilos-sprint1.apk` en emulador API 37 con BackVynils corriendo y abrir la app | Esperado: catálogo con álbumes / Observado: "No pudimos conectarnos con el servidor" (`SocketTimeoutException` a `10.0.2.2:3000` desde `10.0.2.16`) | [#53](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/53) | Abierto; solución temporal verificada: `adb reverse tcp:3000 tcp:3000` + `-Pvinilos.apiUrl=http://localhost:3000/` |

Reporte completo con versión, ambiente, logcat, capturas y observaciones: [`docs/pruebas/sprint-1/defectos.md`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-1/defectos.md) ([PR #54](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/54)).

**Formato obligatorio por defecto:** versión/commit, dispositivo y Android API, datos de entrada, precondiciones, pasos numerados, resultado esperado, resultado observado, captura/video/logcat, severidad (bloqueante/alta/media/baja), responsable, PR de corrección y evidencia de re-prueba. Crear un [issue de defecto](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/new) por hallazgo reproducible.

**Regla de cierre:** ningún defecto bloqueante o crítico abierto en HU01/HU02; defectos menores documentados y aceptados explícitamente por el Product Owner si procede.

## 9. Trazabilidad de código y evidencias

| Requisito académico | Evidencia técnica requerida | Enlace a incorporar | Estado |
|---|---|---|---|
| 1. Kotlin y UI Android nativa | `.kt`, pantallas y APK | [Código](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/main/Vinilos) + PR específico | Verificar |
| 2. Pruebas E2E | Test instrumentado y reporte de ejecución | PR y reporte Gradle | Pendiente |
| 3. MVVM, Repository, Service Adapter | Clases, interfaces, diagrama y pruebas | [Diagramas](Arquitectura-del-Sistema) y PRs #49, #50, #51 | Hecho |
| 4. Android Jetpack | ViewModel, Lifecycle, Navigation y UI | Dependencias Gradle y código | Pendiente |
| 5. Ingeniería ágil | Issues, tablero, milestones, PR, DoD, retrospectiva | [Issues](https://github.com/AJDeLavalle/App-Vinilos-movil/issues) / [Projects](https://github.com/AJDeLavalle/App-Vinilos-movil/projects) | Verificar |

### Matriz HU → implementación → prueba → evidencia

| HU | Modelo / ViewModel / Repository | Pantalla | E2E | PR | Resultado |
|---|---|---|---|---|---|
| HU01 | Enlazar clases reales | Enlazar catálogo | CP-01 a CP-04 | Pendiente | Sin verificar |
| HU02 | Enlazar clases reales | Enlazar detalle | CP-05 a CP-08 | Pendiente | Sin verificar |

### Definición de Terminado (DoD)

- [ ] Historia validada por el Product Owner y criterios de aceptación satisfechos.
- [ ] Kotlin compilable, UI nativa y navegación funcional.
- [ ] MVVM y separación UI/datos aplicados y documentados.
- [ ] Repository y Service Adapter comprobables en código.
- [ ] Pruebas unitarias e instrumentadas relevantes ejecutadas con reporte.
- [ ] PR revisado y fusionado; issue y milestone actualizados.
- [ ] Sin defectos bloqueantes abiertos.
- [ ] README, arquitectura, pruebas y Wiki actualizados.
- [ ] APK instalable publicado y probado en dispositivo/emulador.
- [ ] Demo funcional grabada o documentada.

## 10. Retrospectiva del Sprint 1

**Método:** Start–Stop–Continue con revisión de datos del sprint y compromisos SMART. Completar tras Sprint Review; no presentar propuestas como acuerdos ya adoptados.

| Dimensión | Pregunta para el equipo | Evidencia |
|---|---|---|
| Continue | ¿Qué práctica ayudó a entregar catálogo/detalle? | PR, actas, tablero |
| Stop | ¿Qué generó retrabajo o bloqueos? | Issues, defectos, tiempos |
| Start | ¿Qué experimento de mejora adoptaremos? | Acción con dueño y fecha |

| Indicador | Meta propuesta | Resultado real |
|---|---|---|
| Historias terminadas | 2 | Pendiente |
| Puntos terminados | 6 (si se ratifican estimaciones) | Pendiente |
| E2E críticos exitosos | 100 % | Pendiente |
| PR revisados | 100 % | Pendiente |
| Defectos bloqueantes abiertos | 0 | Pendiente |
| APK instalable | 1 | Pendiente |

**Acta de retrospectiva:** fecha, asistentes, facilitador, observaciones, votación/priorización, máximo tres acciones SMART con responsables y fecha de revisión, enlace a coevaluación consolidada cuando corresponda. Adjuntar acta aprobada, no inventar resultados.

## 11. Lista de verificación de entrega — Iteración 1

- [ ] APK descargable e instalable desde Release.
- [ ] README con instrucciones de compilación, instalación y ejecución.
- [ ] Tablero con estados reales, issues, responsables, labels y milestone.
- [ ] Wiki Sprint 1 enlazada desde Home y Sprint 0.
- [ ] GitFlow o flujo de ramas adoptado, documentado y evidenciado con PR.
- [ ] HU01 y HU02 implementadas, integradas y demostradas.
- [ ] Diagrama de arquitectura y código MVVM/Repository/Service Adapter coherentes.
- [ ] Componentes Jetpack identificados y justificados.
- [ ] Estrategia, inventario y scripts de pruebas versionados.
- [ ] E2E ejecutadas en dispositivo/emulador, con reporte y evidencias.
- [ ] Defectos documentados y tratados.
- [ ] Retrospectiva real con acciones de mejora.


