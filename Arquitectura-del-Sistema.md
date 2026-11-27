> **Estado:** Sprint 3 (versión final). Refleja el código de la rama `develop` con las 8 historias del MVP (HU01 catálogo, HU02 detalle de álbum, HU03 listado de artistas, HU04 detalle de artista, HU05 listado de coleccionistas, HU06 detalle de coleccionista, HU07 crear álbum y HU08 asociar tracks a un álbum).

## 1. Contexto

Vinilos es una app Android nativa en **Kotlin** con **Jetpack Compose** que consume la API REST [BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils) (NestJS + PostgreSQL). `minSdk` 22 (Android 5.1) y `targetSdk` 37. La app usa estos endpoints:

| Endpoint | Uso | HU |
|---|---|---|
| `GET /albums` | Catálogo de álbumes | HU01 |
| `GET /albums/{id}` | Detalle de un álbum con tracks, intérpretes y comentarios | HU02, HU08 |
| `GET /musicians`, `GET /bands` | Listado de artistas y selector de artista al crear un álbum | HU03, HU07 |
| `GET /musicians/{id}`, `GET /bands/{id}` | Detalle del artista | HU04 |
| `GET /prizes` | Nombre y organización de los premios del artista | HU04 |
| `POST /albums` | Crear un álbum | HU07 |
| `POST /albums/{id}/musicians/{musicianId}`, `POST /albums/{id}/bands/{bandId}` | Asociar el artista al álbum creado | HU07 |
| `POST /albums/{id}/tracks` | Asociar un track a un álbum | HU08 |
| `GET /collectors` | Listado de coleccionistas | HU05 |
| `GET /collectors/{id}`, `GET /collectors/{id}/albums` | Detalle del coleccionista y su colección | HU06 |

### Ambientes del backend

| Build | URL (`BuildConfig.API_BASE_URL`) | Backend |
|---|---|---|
| debug | `http://10.0.2.2:3000/` | BackVynils local en Docker (desde el emulador) |
| release | `https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/` | BackVynils en Heroku ([PR #81](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/81)) |

Desde el Sprint 2 el release usa BackVynils desplegado en Heroku. Las URLs se pueden sobrescribir con `-Pvinilos.apiUrl=...` (debug) y `-Pvinilos.apiUrl.release=...`.

## 2. Decisión de arquitectura: MVVM + Repository + Service Adapter

Se sigue la [guía de arquitectura de Android](https://developer.android.com/topic/architecture?hl=es-419): separación por capas, fuente única de verdad y flujo unidireccional de estado (la UI envía eventos al ViewModel y observa su estado).

| Capa | Patrón | Clases | Responsabilidad |
|---|---|---|---|
| UI | View (MVVM) | `AlbumListScreen`, `AlbumDetailScreen`, `ArtistListScreen`, `ArtistDetailScreen`, `CreateAlbumScreen`, `AssociateTrackScreen`, `CollectorListScreen`, `CollectorDetailScreen`, `VinilosApp` | Pintar el estado con Compose y enviar eventos (clic, reintentar, guardar). No hace llamadas HTTP. |
| Presentación | ViewModel (MVVM) | Un ViewModel por pantalla, por ejemplo `AlbumListViewModel`, `ArtistDetailViewModel`, `CreateAlbumViewModel` | Pedir datos al repositorio y exponer un `StateFlow` (`Loading`, `Success`, `Empty`, `Error`; en los formularios, el estado del formulario y del envío). Sobrevive a la rotación. |
| Datos | Repository | `AlbumRepository`, `ArtistRepository`, `CollectorRepository` (interfaces) y sus `*Impl` | Punto único de acceso a los datos. Decide el hilo (`Dispatchers.IO`) y usa `MemoryCache` en las lecturas. La UI depende de la interfaz, así que las pruebas la reemplazan por un `Fake*Repository`. |
| Datos | Caché | `MemoryCache` (`data/cache`) | Caché en memoria acotada (LRU) con vencimiento de 2 minutos, invalidada en cada escritura. |
| Datos | Service Adapter | `AlbumServiceAdapter`, `ArtistServiceAdapter`, `CollectorServiceAdapter`, sus `*ApiService` (Retrofit) y los DTO | Llamar a la API y traducir JSON y errores HTTP (404 → `*NotFoundException`, 400 → `Invalid*Exception`) al modelo de dominio. Pide recursos independientes en paralelo. |
| Dominio | Modelo | `Album`, `Track`, `Performer`, `Comment`, `Artist`, `ArtistPrize`, `Collector`, `NewAlbum`, `NewTrack` | Modelo independiente de la UI y de la red. |

Las dependencias se crean a mano en `AppContainer` (inyección manual) y se exponen desde `VinilosApplication`. Los tres servicios comparten un solo `Retrofit` y un solo `OkHttpClient`. La URL del backend se fija al compilar en `BuildConfig.API_BASE_URL`.

## 3. Diagrama de componentes

```mermaid
flowchart LR
  subgraph App["App Android Vinilos"]
    direction LR
    UI["«component»<br/>UI Compose<br/>(pantallas + navegación)"]
    VM["«component»<br/>ViewModels"]
    REPO["«component»<br/>Repositories<br/>(Album, Artist, Collector)"]
    CACHE["«component»<br/>MemoryCache<br/>(LRU + vencimiento)"]
    ADAPTER["«component»<br/>Service Adapters"]
    DI["«component»<br/>AppContainer (DI)"]
    APPCLS["«component»<br/>VinilosApplication<br/>(Coil, StrictMode, onTrimMemory)"]
    UI -- "observa StateFlow / envía eventos" --> VM
    VM -- "interfaces de repositorio" --> REPO
    REPO -- "getOrLoad / invalida" --> CACHE
    REPO -- "lecturas y escrituras" --> ADAPTER
    DI -. crea .-> REPO
    DI -. crea .-> ADAPTER
    APPCLS -. "clearCaches()" .-> DI
  end
  subgraph Libs["Librerías"]
    RETROFIT["«component»<br/>Retrofit + Gson<br/>+ un solo OkHttpClient"]
    COIL["«component»<br/>Coil 2 (imágenes)<br/>memoria 15 % + disco 50 MB"]
  end
  subgraph Backend["BackVynils"]
    API["«component»<br/>API REST NestJS"]
    DB[("PostgreSQL")]
    API --> DB
  end
  ADAPTER --> RETROFIT
  RETROFIT -- "HTTP JSON<br/>debug: http://10.0.2.2:3000/ (Docker local)<br/>release: Heroku (vinilos-oozma-kappa)" --> API
  UI --> COIL
  APPCLS --> COIL
  COIL -- "HTTPS (portadas e imágenes)" --> IMG["Servidores de imágenes"]
```

[Ver diagrama completo (imagen)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/arquitectura/componentes.png)

## 4. Diagrama de paquetes

Paquete raíz: `co.edu.uniandes.vinilos`. Las flechas indican "depende de".

```mermaid
flowchart TB
  subgraph root["co.edu.uniandes.vinilos"]
    APP["(raíz)<br/>MainActivity<br/>VinilosApplication"]
    subgraph ui["ui"]
      NAV["ui.navigation"]
      ALBUMS["ui.albums"]
      DETAIL["ui.detail"]
      CREATE["ui.create"]
      TRACKS["ui.tracks"]
      ARTISTS["ui.artists"]
      COLLECTORS["ui.collectors"]
      COMMON["ui.common"]
      THEME["ui.theme"]
    end
    subgraph domain["domain"]
      MODEL["domain.model"]
      DREPO["domain.repository"]
    end
    subgraph data["data"]
      RREPO["data.repository"]
      CACHE["data.cache"]
      REMOTE["data.remote"]
      DTO["data.remote.dto"]
    end
    DI["di"]
  end
  APP --> DI
  APP --> NAV
  APP --> THEME
  NAV --> ALBUMS
  NAV --> DETAIL
  NAV --> CREATE
  NAV --> TRACKS
  NAV --> ARTISTS
  NAV --> COLLECTORS
  NAV --> COMMON
  ALBUMS --> COMMON
  DETAIL --> COMMON
  CREATE --> COMMON
  TRACKS --> COMMON
  ARTISTS --> COMMON
  COLLECTORS --> COMMON
  ALBUMS --> DREPO
  DETAIL --> DREPO
  CREATE --> DREPO
  TRACKS --> DREPO
  ARTISTS --> DREPO
  COLLECTORS --> DREPO
  ALBUMS --> MODEL
  DETAIL --> MODEL
  CREATE --> MODEL
  TRACKS --> MODEL
  ARTISTS --> MODEL
  COLLECTORS --> MODEL
  DREPO --> MODEL
  RREPO --> DREPO
  RREPO --> CACHE
  RREPO --> REMOTE
  REMOTE --> DTO
  REMOTE --> MODEL
  DI --> RREPO
  DI --> REMOTE
```

[Ver diagrama completo (imagen)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/arquitectura/paquetes.png)

Para no saturar el diagrama no se dibujan las dependencias de detalle (por ejemplo, `ui.detail` usa componentes de `ui.albums` y `ui.collectors` abre pantallas de artistas y álbumes mediante `ui.navigation`).

| Paquete | Contenido |
|---|---|
| (raíz) | `MainActivity`, `VinilosApplication` (cargador de imágenes de Coil, StrictMode en debug, `onTrimMemory`) |
| `di` | `AppContainer`, `createAlbumApiService()`, `createArtistApiService()`, `createCollectorApiService()`, `createRetrofit()` |
| `ui.navigation` | `VinilosApp` (NavHost + barra inferior), `Routes`, `TopLevelDestination` |
| `ui.albums` | `AlbumListScreen`, `AlbumListViewModel`, `AlbumListUiState` (HU01) |
| `ui.detail` | `AlbumDetailScreen`, `AlbumDetailViewModel`, `AlbumDetailUiState` (HU02) |
| `ui.create` | `CreateAlbumScreen`, `CreateAlbumViewModel`, `AlbumForm` y su validación (HU07) |
| `ui.tracks` | `AssociateTrackScreen`, `AssociateTrackViewModel`, `TrackForm` (HU08) |
| `ui.artists` | `ArtistListScreen`, `ArtistListViewModel`, `ArtistDetailScreen`, `ArtistDetailViewModel` (HU03, HU04) |
| `ui.collectors` | `CollectorListScreen`, `CollectorListViewModel`, `CollectorDetailScreen`, `CollectorDetailViewModel` (HU05, HU06) |
| `ui.common` | `StateViews` (`LoadingView`, `EmptyView`, `ErrorView`), `DetailSections`, `ErrorType`, `VinilosTopBar` (barra superior con título como encabezado y botón de regreso; crece con la fuente grande), `ViewDetailsLink` (enlace «Ver detalles ›» de las tarjetas; el «›» queda oculto a TalkBack), `TestTagsAsResourceId` (`Modifier.exposeTestTagsAsResourceId()`: expone los `testTag` como resource-id para uiautomator y Firebase Robo) |
| `ui.theme` | `VinilosTheme`, colores y tipografía |
| `domain.model` | `Album`, `Track`, `Comment`, `Performer`, `Artist`, `ArtistType`, `ArtistPrize`, `Collector`, `NewAlbum`, `NewTrack` y las excepciones `AlbumNotFoundException`, `ArtistNotFoundException`, `CollectorNotFoundException`, `InvalidAlbumException`, `InvalidTrackException` |
| `domain.repository` | `AlbumRepository`, `ArtistRepository`, `CollectorRepository` |
| `data.repository` | `AlbumRepositoryImpl`, `ArtistRepositoryImpl`, `CollectorRepositoryImpl` |
| `data.cache` | `MemoryCache`, `getOrLoad()` |
| `data.remote` | `AlbumApiService`, `ArtistApiService`, `CollectorApiService`, los tres `*ServiceAdapter`, `UserAgentInterceptor` y las funciones `toDomain()` |
| `data.remote.dto` | `AlbumDto`, `NewAlbumDto`, `NewTrackDto`, `TrackDto`, `CommentDto`, `PerformerDto`, `ArtistDto`, `PrizeDto`, `PerformerPrizeDto`, `CollectorDto`, `CollectorAlbumDto` |

La capa `domain` no depende de ninguna otra: `ui` y `data` dependen de ella. Así la UI no conoce Retrofit ni los DTO.

## 5. Diagramas de clases

Se dividen por capa para que se puedan leer. Cubren HU01 a HU08.

### 5.1 Presentación: pantallas, ViewModels y estados

```mermaid
classDiagram
  direction LR

  class AlbumListScreen { <<Composable>> }
  class AlbumDetailScreen { <<Composable>> }
  class ArtistListScreen { <<Composable>> }
  class ArtistDetailScreen { <<Composable>> }
  class CreateAlbumScreen { <<Composable>> }
  class AssociateTrackScreen { <<Composable>> }
  class CollectorListScreen { <<Composable>> }
  class CollectorDetailScreen { <<Composable>> }

  class AlbumListViewModel {
    +uiState: StateFlow~AlbumListUiState~
    +loadAlbums()
    +refresh()
  }
  class AlbumDetailViewModel {
    +uiState: StateFlow~AlbumDetailUiState~
    +loadAlbum()
    +refresh()
  }
  class ArtistListViewModel {
    +uiState: StateFlow~ArtistListUiState~
    +loadArtists()
  }
  class ArtistDetailViewModel {
    +uiState: StateFlow~ArtistDetailUiState~
    +loadArtist()
  }
  class CreateAlbumViewModel {
    +uiState: StateFlow~CreateAlbumUiState~
    +loadArtists()
    +save()
  }
  class AssociateTrackViewModel {
    +uiState: StateFlow~AssociateTrackUiState~
    +loadAlbum()
    +save()
  }
  class CollectorListViewModel {
    +uiState: StateFlow~CollectorListUiState~
    +loadCollectors()
  }
  class CollectorDetailViewModel {
    +uiState: StateFlow~CollectorDetailUiState~
    +loadCollector()
  }

  class UiState {
    <<sealed interface, uno por pantalla>>
    Loading
    Success(datos)
    Empty (solo listados)
    Error(type: ErrorType)
  }
  class ErrorType {
    <<enumeration>>
    NETWORK
    NOT_FOUND
    UNKNOWN
  }
  class CreateAlbumUiState {
    +form: AlbumForm
    +errors: Map~AlbumField, AlbumFieldError~
    +artistOptions: ArtistOptions
    +submission: Submission
  }
  class AssociateTrackUiState {
    +album: AlbumLoad
    +form: TrackForm
    +submission: TrackSubmission
  }
  class TrackSubmission {
    <<sealed interface>>
    Idle
    Sending
    Saved
    Failed(error: TrackSubmitError)
  }

  AlbumListScreen --> AlbumListViewModel
  AlbumDetailScreen --> AlbumDetailViewModel
  ArtistListScreen --> ArtistListViewModel
  ArtistDetailScreen --> ArtistDetailViewModel
  CreateAlbumScreen --> CreateAlbumViewModel
  AssociateTrackScreen --> AssociateTrackViewModel
  CollectorListScreen --> CollectorListViewModel
  CollectorDetailScreen --> CollectorDetailViewModel
  AlbumListViewModel --> UiState
  AlbumDetailViewModel --> UiState
  ArtistListViewModel --> UiState
  ArtistDetailViewModel --> UiState
  CollectorListViewModel --> UiState
  CollectorDetailViewModel --> UiState
  UiState --> ErrorType
  CreateAlbumViewModel --> CreateAlbumUiState
  AssociateTrackViewModel --> AssociateTrackUiState
  AssociateTrackUiState --> TrackSubmission
```

[Ver diagrama completo (imagen)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/arquitectura/clases-presentacion.png)

### 5.2 Datos: repositorios, caché, adapters y servicios

```mermaid
classDiagram
  direction TB

  class AlbumRepository {
    <<interface>>
    +getAlbums() List~Album~
    +getAlbum(albumId) Album
    +createAlbum(album: NewAlbum) Album
    +addArtistToAlbum(albumId, artistId, type)
    +addTrack(albumId, track: NewTrack) Track
  }
  class ArtistRepository {
    <<interface>>
    +getArtists() List~Artist~
    +getArtist(artistId, type) Artist
  }
  class CollectorRepository {
    <<interface>>
    +getCollectors() List~Collector~
    +getCollector(collectorId) Collector
  }
  class AlbumRepositoryImpl {
    -listCache: MemoryCache
    -detailCache: MemoryCache
    -onAlbumsChanged: () -> Unit
    +clearCache()
  }
  class ArtistRepositoryImpl {
    -listCache: MemoryCache
    -detailCache: MemoryCache
    +clearCache()
  }
  class CollectorRepositoryImpl {
    -listCache: MemoryCache
    -detailCache: MemoryCache
    +clearCache()
  }
  class MemoryCache~K, V~ {
    -maxEntries: Int
    -ttlMillis: Long
    +get(key) V?
    +set(key, value)
    +remove(key)
    +clear()
  }
  class AlbumServiceAdapter {
    +getAlbums() List~Album~
    +getAlbum(albumId) Album
    +createAlbum(album) Album
    +addArtistToAlbum(albumId, artistId, type)
    +addTrack(albumId, track) Track
  }
  class ArtistServiceAdapter {
    +getArtists() List~Artist~
    +getArtist(artistId, type) Artist
  }
  class CollectorServiceAdapter {
    +getCollectors() List~Collector~
    +getCollector(collectorId) Collector
  }
  class AlbumApiService {
    <<Retrofit interface>>
    GET albums, GET albums/id
    POST albums
    POST albums/id/musicians/id, POST albums/id/bands/id
    POST albums/id/tracks
  }
  class ArtistApiService {
    <<Retrofit interface>>
    GET musicians, GET bands
    GET musicians/id, GET bands/id
    GET prizes
  }
  class CollectorApiService {
    <<Retrofit interface>>
    GET collectors, GET collectors/id
    GET collectors/id/albums
  }
  class AppContainer {
    +albumRepository: AlbumRepository
    +artistRepository: ArtistRepository
    +collectorRepository: CollectorRepository
    +clearCaches()
  }

  AlbumRepositoryImpl ..|> AlbumRepository
  ArtistRepositoryImpl ..|> ArtistRepository
  CollectorRepositoryImpl ..|> CollectorRepository
  AlbumRepositoryImpl --> MemoryCache : 2 cachés
  ArtistRepositoryImpl --> MemoryCache : 2 cachés
  CollectorRepositoryImpl --> MemoryCache : 2 cachés
  AlbumRepositoryImpl --> AlbumServiceAdapter
  ArtistRepositoryImpl --> ArtistServiceAdapter
  CollectorRepositoryImpl --> CollectorServiceAdapter
  AlbumServiceAdapter --> AlbumApiService
  ArtistServiceAdapter --> ArtistApiService
  CollectorServiceAdapter --> CollectorApiService
  AlbumRepositoryImpl ..> ArtistRepositoryImpl : invalida vía AppContainer
  AlbumRepositoryImpl ..> CollectorRepositoryImpl : invalida vía AppContainer
  AppContainer ..> AlbumRepositoryImpl : crea
  AppContainer ..> ArtistRepositoryImpl : crea
  AppContainer ..> CollectorRepositoryImpl : crea
```

[Ver diagrama completo (imagen)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/arquitectura/clases-datos.png)

### 5.3 Dominio

```mermaid
classDiagram
  direction LR

  class Album {
    +id: Int
    +name: String
    +cover: String
    +releaseDate: String
    +description: String
    +genre: String
    +recordLabel: String
    +releaseYear: String
    +performerNames: String
    +subtitle(separator) String
  }
  class Track {
    +id: Int
    +name: String
    +duration: String
  }
  class Performer {
    +id: Int
    +name: String
    +image: String
  }
  class Comment {
    +id: Int
    +description: String
    +rating: Int
  }
  class Artist {
    +id: Int
    +name: String
    +image: String
    +description: String
    +type: ArtistType
    +date: String
    +year: String
  }
  class ArtistType {
    <<enumeration>>
    MUSICIAN
    BAND
  }
  class ArtistPrize {
    +id: Int
    +name: String
    +organization: String
    +premiationDate: String
  }
  class Collector {
    +id: Int
    +name: String
    +telephone: String
    +email: String
    +albumCount: Int
  }
  class NewAlbum {
    +name: String
    +cover: String
    +releaseDate: String
    +description: String
    +genre: String
    +recordLabel: String
  }
  class NewTrack {
    +name: String
    +duration: String
  }
  class NotFoundExceptions {
    <<AlbumNotFoundException, ArtistNotFoundException, CollectorNotFoundException>>
  }
  class InvalidExceptions {
    <<InvalidAlbumException, InvalidTrackException>>
  }

  Album "1" *-- "0..*" Track
  Album "1" *-- "0..*" Performer
  Album "1" *-- "0..*" Comment
  Artist --> ArtistType
  Artist "1" *-- "0..*" Album : albums
  Artist "1" *-- "0..*" ArtistPrize : prizes
  Collector "1" *-- "0..*" Performer : favoritePerformers
  Collector "1" *-- "0..*" Album : albums
```

[Ver diagrama completo (imagen)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/arquitectura/clases-dominio.png)

### Flujo de HU01 (catálogo)

1. `AlbumListViewModel` se crea con el repositorio y llama a `loadAlbums()`; el estado pasa a `Loading`.
2. `AlbumRepositoryImpl` consulta la caché; si no hay datos vigentes, cambia al hilo de E/S y delega en `AlbumServiceAdapter`, que hace `GET /albums` con Retrofit.
3. El adapter convierte cada `AlbumDto` en `Album` y descarta los que no traen `id`.
4. El ViewModel publica `Success`, `Empty` o `Error`, y `AlbumListScreen` pinta la lista, el mensaje de vacío o el error con botón **Reintentar**.

### Flujo de HU02 (detalle)

1. Al tocar un álbum, `VinilosApp` navega a `albums/{albumId}`; Navigation entrega `albumId` al ViewModel mediante `SavedStateHandle`.
2. `AlbumDetailViewModel` pide `getAlbum(albumId)`. Un 404 se traduce en `AlbumNotFoundException` y luego en `ErrorType.NOT_FOUND`.
3. `AlbumDetailScreen` muestra portada, datos, tracks y comentarios (calificación de 0 a 5).

### Flujo de HU03 y HU04 (artistas)

1. La pestaña **Artistas** abre `ArtistListScreen`. `ArtistServiceAdapter.getArtists()` pide `/musicians` y `/bands` **en paralelo** (`async` en `coroutineScope`) y ordena por nombre sin distinguir mayúsculas.
2. Al tocar un artista, la ruta `artists/{type}/{id}` lleva el tipo (`MUSICIAN` o `BAND`) y el id, porque BackVynils los separa en dos recursos.
3. `getArtist(id, type)` pide `/musicians/{id}` o `/bands/{id}`. Si el artista tiene premiaciones, pide `/prizes` y construye un índice premiación → premio para completar nombre y organización. Un 404 se traduce en `ArtistNotFoundException`.
4. `ArtistDetailScreen` muestra datos, álbumes (cada uno abre su detalle) y premios.

### Flujo de HU07 (crear álbum)

1. Desde el catálogo, `CreateAlbumScreen` carga los artistas con `ArtistRepository.getArtists()` para el selector.
2. `AlbumForm` valida en el cliente nombre, artista, género, sello, fecha (existente y no futura), URL de portada (`http://` o `https://`) y descripción. Si hay errores, no envía.
3. `createAlbum()` hace `POST /albums`. Luego `addArtistToAlbum()` hace `POST /albums/{id}/musicians/{id}` o `/bands/{id}` según el tipo del artista. Si falla la asociación, Reintentar no duplica el álbum.
4. El estado `Submission` pasa por `Sending` (botón deshabilitado), `Saved` o `Failed`. Un segundo toque no repite el envío (DEF-03).
5. El repositorio invalida las cachés de catálogo, artistas y coleccionistas. Al volver, el catálogo se recarga con `refresh()`, sin pasar por `Loading` (DEF-04).

### Flujo de HU05, HU06 y HU08

- **HU05 y HU06:** `CollectorListScreen` pide `GET /collectors`. El detalle pide el coleccionista y sus álbumes (`/collectors/{id}/albums`) en paralelo; si no tiene colección, ignora esa respuesta. Desde el detalle se abre un artista favorito o un álbum de la colección.
- **HU08:** el detalle de álbum tiene "+ Asociar track". `AssociateTrackScreen` valida nombre y duración (`m:ss` o `mm:ss`) y hace `POST /albums/{id}/tracks`. Al guardar, invalida el detalle de ese álbum y el catálogo, y el detalle se recarga con `refresh()`.

### Ajustes del Sprint 3

El Sprint 3 no agregó componentes nuevos. Los cambios técnicos fueron estos:

| Ajuste | Qué cambió | PR |
|---|---|---|
| Semántica de accesibilidad | Las 8 pantallas usan `contentDescription`, `heading()`, `mergeDescendants`, `onClickLabel`, `liveRegion` y `Role.Button`, y los objetivos táctiles miden al menos 48 dp (`MinTouchTarget`). | [#105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105) |
| User-Agent para Wikimedia (DEF-07) | Un `UserAgentInterceptor` pone el User-Agent de la app en el `OkHttpClient` compartido; Wikimedia respondía 403 al User-Agent por defecto de OkHttp. | [#103](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/103) |
| Barra inferior con fuente al 200 % | La barra limita la escala de fuente de sus etiquetas (`MAX_NAV_LABEL_FONT_SCALE`) para no partir «Coleccionistas». | [#113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113) |
| `testTag` como `resource-id` | `Modifier.exposeTestTagsAsResourceId()` expone los `testTag` a uiautomator y Firebase Robo. | [#112](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/112) |
| Ruta de arranque `start_route` | `MainActivity` abre una pantalla interna con el extra `start_route`, solo cuando `BuildConfig.DEBUG` es verdadero; sirve para el Monkey mejorado. | [#106](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/106) |
| Enlace «Ver detalles ›» | `ui.common.ViewDetailsLink` unifica el enlace de las tarjetas de los listados: TalkBack lee «Ver detalles» y el «›» queda oculto (`clearAndSetSemantics`). | [#118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118), [#119](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/119) |

## 6. Modelo de datos

### Modelo del backend (BackVynils)

Entidades de [BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils/tree/master/src). `Band` y `Musician` heredan de `Performer` (herencia de tabla única).

```mermaid
classDiagram
  direction LR
  class Album {
    id: number
    name: string
    cover: string
    releaseDate: Date
    description: string
    genre: GENRE
    recordLabel: RECORD_LABEL
  }
  class Track {
    id: number
    name: string
    duration: string
  }
  class Comment {
    id: number
    description: string
    rating: number
  }
  class Performer {
    <<abstract>>
    id: number
    name: string
    image: string
    description: string
  }
  class Band {
    creationDate: Date
  }
  class Musician {
    birthDate: Date
  }
  class Collector {
    id: number
    name: string
    telephone: string
    email: string
  }
  class CollectorAlbum {
    id: number
    price: number
    status: ALBUM_STATUS
  }
  class Prize {
    id: number
    organization: string
    name: string
    description: string
  }
  class PerformerPrize {
    id: number
    premiationDate: Date
  }

  Album "1" --> "0..*" Track : tracks
  Album "1" --> "0..*" Comment : comments
  Album "0..*" -- "0..*" Performer : performers
  Performer <|-- Band
  Performer <|-- Musician
  Band "0..1" --> "0..*" Musician : musicians
  Collector "1" --> "0..*" Comment : comments
  Collector "0..*" -- "0..*" Performer : favoritePerformers
  Collector "1" --> "0..*" CollectorAlbum : collectorAlbums
  Album "1" --> "0..*" CollectorAlbum : collectorAlbums
  Prize "1" --> "0..*" PerformerPrize : performerPrizes
  Performer "1" --> "0..*" PerformerPrize : performerPrizes
```

[Ver diagrama completo (imagen)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/arquitectura/modelo-backend.png)

### Cobertura en la app

| Entidad del backend | Modelo en la app | Estado |
|---|---|---|
| `Album` | `Album`, `NewAlbum` | HU01, HU02 y HU07. `genre` y `recordLabel` se guardan como texto; al crear se eligen de los valores que acepta el backend (`ALBUM_GENRES`, `ALBUM_RECORD_LABELS`). |
| `Track` | `Track`, `NewTrack` | HU02 y HU08 |
| `Comment` | `Comment` | HU02. Solo `description` y `rating`; el coleccionista aún no se muestra. |
| `Performer` | `Performer` | Parcial: `id`, `name` e `image`, para el intérprete del álbum y los favoritos del coleccionista. |
| `Band`, `Musician` | `Artist` con `ArtistType` | HU03 y HU04. `date` es la fecha de nacimiento (músico) o de creación (banda). |
| `Prize`, `PerformerPrize` | `ArtistPrize` | HU04. El backend entrega las premiaciones dentro del artista y el nombre del premio en `/prizes`; el adapter las une. |
| `Collector` | `Collector` | HU05 y HU06. Los favoritos son `favoritePerformers`. |
| `CollectorAlbum` | — (se usa el `Album` de cada registro) | HU06. Precio y estado del álbum aún no se muestran. |

Cada nueva historia sigue el mismo esquema: un DTO y su `toDomain()` en `data.remote`, un modelo en `domain.model`, una interfaz de repositorio en `domain.repository` con su implementación en `data.repository`, y un ViewModel con su pantalla en `ui`.

## 7. Decisiones y alternativas descartadas

| Decisión | Motivo | Alternativa descartada |
|---|---|---|
| Jetpack Compose para la UI | Es el toolkit recomendado por Android y simplifica pintar estados (`Loading`, `Error`, etc.). | XML + Views + RecyclerView: más código repetitivo para el mismo resultado. |
| `StateFlow` con estados sellados (`sealed interface`) | Un solo estado observable por pantalla; el compilador obliga a manejar todos los casos. | `LiveData` o varias banderas sueltas (`isLoading`, `error`…), que permiten combinaciones inválidas. |
| Retrofit + Gson + OkHttp | Estándar en Android, con soporte para corrutinas y logging en debug. | Volley: menos idiomático con corrutinas. |
| Inyección manual (`AppContainer`) | Tres repositorios; evita configurar un framework. | Hilt: se puede adoptar si crece el número de repositorios. |
| Service Adapter separado del Repository | El adapter aísla el formato de la API (DTO, códigos HTTP); el repositorio decide de dónde vienen los datos y en qué hilo. | Llamar a Retrofit desde el repositorio: mezcla red y dominio, y complica las pruebas. |
| `minSdk 22`, librerías fijadas a versiones compatibles | Requisito de soporte para dispositivos antiguos (ver README). | Usar las versiones más recientes de AndroidX, que exigen API 23. |
| `MemoryCache` LRU con vencimiento de 2 minutos en los repositorios | Evita repetir consultas al volver a una pantalla, acota la memoria y no deja datos viejos si otros usuarios editan el backend. Cada escritura invalida lo que cambió. | Caché sin límite ni vencimiento (crece con cada detalle y muestra datos desactualizados); caché HTTP de OkHttp (no controla la invalidación tras escribir). |
| Un solo `Retrofit` y `OkHttpClient` | Un pool de conexiones y de hilos en lugar de tres, y la conexión se reutiliza entre pantallas. | Un cliente por servicio. |
| Peticiones independientes en paralelo (`async` en `coroutineScope`) | Una sola ida y vuelta de espera; si una falla o la pantalla se cierra, la otra se cancela. | Peticiones en serie. |
| R8 activado en release con regla para los DTO | APK de 8,2 MB a 1,7 MB; los DTO se conservan porque Gson los llena por reflexión. | Release sin optimizar. |
| BackVynils en Heroku para el release | Backend administrado por el equipo, con Postgres y los mismos datos semilla. | Firebase (Sprint 1); Render (descartado). |
| Permiso `ACCESS_LOCAL_NETWORK` solo en debug | Android 17 lo exige para llegar al backend local (`10.0.2.2`); producción usa un servidor público. | Bajar `targetSdk` a 36: evita el permiso, pero deja la app en modo de compatibilidad. |

## Historial

| Sprint | Cambio |
|--------|--------|
| 1 | Diagramas de componentes, paquetes y clases de HU01/HU02; modelo de datos del backend y su cobertura en la app |
| 2 | Diagramas de componentes, paquetes y clases ampliados a HU01 a HU08 (artistas, crear álbum, coleccionistas, asociar tracks); `data.cache.MemoryCache`; un solo cliente HTTP; backend de producción en Heroku; modelo de datos y decisiones actualizados |
| 3 | Versión final sin componentes nuevos (sección «Ajustes del Sprint 3»): `UserAgentInterceptor` en el cliente HTTP compartido para DEF-07 (#103); semántica de accesibilidad en las 8 pantallas (#105); `testTag` expuestos como resource-id con `exposeTestTagsAsResourceId()` (#112); barra inferior legible con la fuente al 200 % (#113); `ui.common.ViewDetailsLink` para el enlace «Ver detalles ›» de los listados (#118, #119) |
