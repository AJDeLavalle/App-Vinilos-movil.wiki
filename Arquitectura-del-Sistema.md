# Arquitectura del Sistema

> **Estado:** Sprint 1 (tarea T04). Refleja el código de la rama `develop` con HU01 (catálogo de álbumes) y HU02 (detalle de álbum, con tracks y comentarios).

## 1. Contexto

Vinilos es una app Android nativa en **Kotlin** con **Jetpack Compose** que consume la API REST [BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils) (NestJS + PostgreSQL). En el Sprint 1 la app usa dos endpoints:

| Endpoint | Uso | HU |
|---|---|---|
| `GET /albums` | Catálogo de álbumes | HU01 |
| `GET /albums/{id}` | Detalle de un álbum con tracks, intérpretes y comentarios | HU02 |

## 2. Decisión de arquitectura: MVVM + Repository + Service Adapter

Se sigue la [guía de arquitectura de Android](https://developer.android.com/topic/architecture?hl=es-419): separación por capas, fuente única de verdad y flujo unidireccional de estado (la UI envía eventos al ViewModel y observa su estado).

| Capa | Patrón | Clases | Responsabilidad |
|---|---|---|---|
| UI | View (MVVM) | `AlbumListScreen`, `AlbumDetailScreen`, `VinilosApp` | Pintar el estado con Compose y enviar eventos (clic, reintentar). No hace llamadas HTTP. |
| Presentación | ViewModel (MVVM) | `AlbumListViewModel`, `AlbumDetailViewModel` | Pedir datos al repositorio y exponer un `StateFlow` con los estados `Loading`, `Success`, `Empty` y `Error`. Sobrevive a la rotación. |
| Datos | Repository | `AlbumRepository` (interfaz), `AlbumRepositoryImpl` | Punto único de acceso a los datos. La UI depende de la interfaz, así que las pruebas la reemplazan por un `FakeAlbumRepository`. |
| Datos | Service Adapter | `AlbumServiceAdapter`, `AlbumApiService`, DTOs | Llamar a la API con Retrofit y traducir JSON y errores HTTP (404 → `AlbumNotFoundException`) al modelo de dominio. |
| Dominio | Modelo | `Album`, `Track`, `Performer`, `Comment` | Modelo independiente de la UI y de la red. |

Las dependencias se crean a mano en `AppContainer` (inyección manual) y se exponen desde `VinilosApplication`. La URL del backend se fija al compilar en `BuildConfig.API_BASE_URL`.

## 3. Diagrama de componentes

```mermaid
flowchart LR
  subgraph App["App Android Vinilos"]
    direction LR
    UI["«component»<br/>UI Compose<br/>(pantallas + navegación)"]
    VM["«component»<br/>ViewModels"]
    REPO["«component»<br/>Repository"]
    ADAPTER["«component»<br/>Service Adapter"]
    DI["«component»<br/>AppContainer (DI)"]
    UI -- "observa StateFlow / envía eventos" --> VM
    VM -- "AlbumRepository" --> REPO
    REPO -- "getAlbums() / getAlbum(id)" --> ADAPTER
    DI -. crea .-> REPO
    DI -. crea .-> ADAPTER
  end
  subgraph Libs["Librerías"]
    RETROFIT["«component»<br/>Retrofit + Gson + OkHttp"]
    COIL["«component»<br/>Coil (imágenes)"]
  end
  subgraph Backend["BackVynils (Docker o servidor)"]
    API["«component»<br/>API REST NestJS"]
    DB[("PostgreSQL")]
    API --> DB
  end
  ADAPTER --> RETROFIT
  RETROFIT -- "HTTP JSON<br/>GET /albums, GET /albums/{id}" --> API
  UI --> COIL
  COIL -- "HTTPS (portadas)" --> IMG["Servidores de imágenes"]
```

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
      COMMON["ui.common"]
      THEME["ui.theme"]
    end
    subgraph domain["domain"]
      MODEL["domain.model"]
      DREPO["domain.repository"]
    end
    subgraph data["data"]
      RREPO["data.repository"]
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
  NAV --> COMMON
  ALBUMS --> COMMON
  DETAIL --> COMMON
  DETAIL --> ALBUMS
  ALBUMS --> DREPO
  DETAIL --> DREPO
  ALBUMS --> MODEL
  DETAIL --> MODEL
  DREPO --> MODEL
  RREPO --> DREPO
  RREPO --> REMOTE
  REMOTE --> DTO
  REMOTE --> MODEL
  DI --> RREPO
  DI --> REMOTE
```

| Paquete | Contenido |
|---|---|
| (raíz) | `MainActivity`, `VinilosApplication` |
| `di` | `AppContainer`, `createAlbumApiService()` |
| `ui.navigation` | `VinilosApp` (NavHost + barra inferior), `Routes`, `TopLevelDestination` |
| `ui.albums` | `AlbumListScreen`, `AlbumListViewModel`, `AlbumListUiState` |
| `ui.detail` | `AlbumDetailScreen`, `AlbumDetailViewModel`, `AlbumDetailUiState` |
| `ui.common` | `LoadingView`, `EmptyView`, `ErrorView`, `ComingSoonScreen`, `ErrorType` |
| `ui.theme` | `VinilosTheme`, colores y tipografía |
| `domain.model` | `Album`, `Track`, `Performer`, `Comment`, `AlbumNotFoundException` |
| `domain.repository` | `AlbumRepository` |
| `data.repository` | `AlbumRepositoryImpl` |
| `data.remote` | `AlbumApiService`, `AlbumServiceAdapter` y las funciones `toDomain()` |
| `data.remote.dto` | `AlbumDto`, `TrackDto`, `PerformerDto`, `CommentDto` |

La capa `domain` no depende de ninguna otra: `ui` y `data` dependen de ella. Así la UI no conoce Retrofit ni los DTO.

## 5. Diagrama de clases (HU01 y HU02)

```mermaid
classDiagram
  direction LR

  class AlbumListScreen {
    <<Composable>>
    +AlbumListScreen(viewModel, onAlbumClick)
  }
  class AlbumDetailScreen {
    <<Composable>>
    +AlbumDetailScreen(viewModel, onBack)
  }

  class AlbumListViewModel {
    -repository: AlbumRepository
    +uiState: StateFlow~AlbumListUiState~
    +loadAlbums()
  }
  class AlbumDetailViewModel {
    -albumId: Int
    -repository: AlbumRepository
    +uiState: StateFlow~AlbumDetailUiState~
    +loadAlbum()
  }

  class AlbumListUiState {
    <<sealed interface>>
    Loading
    Success(albums)
    Empty
    Error(type)
  }
  class AlbumDetailUiState {
    <<sealed interface>>
    Loading
    Success(album)
    Error(type)
  }
  class ErrorType {
    <<enumeration>>
    NETWORK
    NOT_FOUND
    UNKNOWN
  }

  class AlbumRepository {
    <<interface>>
    +getAlbums() List~Album~
    +getAlbum(albumId: Int) Album
  }
  class AlbumRepositoryImpl {
    -serviceAdapter: AlbumServiceAdapter
    -ioDispatcher: CoroutineDispatcher
    +getAlbums() List~Album~
    +getAlbum(albumId: Int) Album
  }
  class AlbumServiceAdapter {
    -api: AlbumApiService
    +getAlbums() List~Album~
    +getAlbum(albumId: Int) Album
  }
  class AlbumApiService {
    <<Retrofit interface>>
    +getAlbums() List~AlbumDto~
    +getAlbum(albumId: Int) AlbumDto
  }
  class AlbumDto {
    +id: Int?
    +name: String?
    +cover: String?
    +releaseDate: String?
    +description: String?
    +genre: String?
    +recordLabel: String?
    +tracks: List~TrackDto~?
    +performers: List~PerformerDto~?
    +comments: List~CommentDto~?
  }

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
  class AlbumNotFoundException {
    +albumId: Int
  }

  class AppContainer {
    +albumRepository: AlbumRepository
  }

  AlbumListScreen --> AlbumListViewModel : observa uiState
  AlbumDetailScreen --> AlbumDetailViewModel : observa uiState
  AlbumListViewModel --> AlbumListUiState
  AlbumDetailViewModel --> AlbumDetailUiState
  AlbumListUiState --> ErrorType
  AlbumDetailUiState --> ErrorType
  AlbumListViewModel --> AlbumRepository
  AlbumDetailViewModel --> AlbumRepository
  AlbumRepositoryImpl ..|> AlbumRepository
  AlbumRepositoryImpl --> AlbumServiceAdapter
  AlbumServiceAdapter --> AlbumApiService
  AlbumServiceAdapter ..> AlbumDto : toDomain()
  AlbumServiceAdapter ..> AlbumNotFoundException : lanza en 404
  AlbumApiService ..> AlbumDto
  AppContainer ..> AlbumRepositoryImpl : crea
  Album "1" *-- "0..*" Track
  Album "1" *-- "0..*" Performer
  Album "1" *-- "0..*" Comment
```

### Flujo de HU01 (catálogo)

1. `AlbumListViewModel` se crea con el repositorio y llama a `loadAlbums()`; el estado pasa a `Loading`.
2. `AlbumRepositoryImpl` cambia al hilo de E/S y delega en `AlbumServiceAdapter`, que hace `GET /albums` con Retrofit.
3. El adapter convierte cada `AlbumDto` en `Album` y descarta los que no traen `id`.
4. El ViewModel publica `Success`, `Empty` o `Error`, y `AlbumListScreen` pinta la lista, el mensaje de vacío o el error con botón **Reintentar**.

### Flujo de HU02 (detalle)

1. Al tocar un álbum, `VinilosApp` navega a `albums/{albumId}`; Navigation entrega `albumId` al ViewModel mediante `SavedStateHandle`.
2. `AlbumDetailViewModel` pide `getAlbum(albumId)`. Un 404 se traduce en `AlbumNotFoundException` y luego en `ErrorType.NOT_FOUND`.
3. `AlbumDetailScreen` muestra portada, datos, tracks y comentarios (calificación de 0 a 5).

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

### Cobertura en la app

| Entidad del backend | Modelo en la app | Estado |
|---|---|---|
| `Album` | `Album` | Sprint 1 (HU01, HU02). `genre` y `recordLabel` se guardan como texto. |
| `Track` | `Track` | Sprint 1 (HU02) |
| `Comment` | `Comment` | Sprint 1 (HU02). Solo `description` y `rating`; el coleccionista aún no se muestra. |
| `Performer` | `Performer` | Sprint 1, parcial: `id`, `name` e `image`, para mostrar el intérprete del álbum. |
| `Band`, `Musician` | — | Pendiente: historias de artistas (pestaña **Artistas**, hoy "próximamente"). |
| `Collector`, `CollectorAlbum` | — | Pendiente: historias de coleccionistas (pestaña **Coleccionistas**). |
| `Prize`, `PerformerPrize` | — | Pendiente: premios de los artistas. |

Cada nueva historia sigue el mismo esquema: un DTO y su `toDomain()` en `data.remote`, un modelo en `domain.model`, una interfaz de repositorio en `domain.repository` con su implementación en `data.repository`, y un ViewModel con su pantalla en `ui`.

## 7. Decisiones y alternativas descartadas

| Decisión | Motivo | Alternativa descartada |
|---|---|---|
| Jetpack Compose para la UI | Es el toolkit recomendado por Android y simplifica pintar estados (`Loading`, `Error`, etc.). | XML + Views + RecyclerView: más código repetitivo para el mismo resultado. |
| `StateFlow` con estados sellados (`sealed interface`) | Un solo estado observable por pantalla; el compilador obliga a manejar todos los casos. | `LiveData` o varias banderas sueltas (`isLoading`, `error`…), que permiten combinaciones inválidas. |
| Retrofit + Gson + OkHttp | Estándar en Android, con soporte para corrutinas y logging en debug. | Volley: menos idiomático con corrutinas. |
| Inyección manual (`AppContainer`) | Pocas dependencias en el Sprint 1; evita configurar un framework. | Hilt: se puede adoptar cuando crezca el número de repositorios. |
| Service Adapter separado del Repository | El adapter aísla el formato de la API (DTO, códigos HTTP); el repositorio decide de dónde vienen los datos y en qué hilo. | Llamar a Retrofit desde el repositorio: mezcla red y dominio, y complica las pruebas. |
| `minSdk 22`, librerías fijadas a versiones compatibles | Requisito de soporte para dispositivos antiguos (ver README). | Usar las versiones más recientes de AndroidX, que exigen API 23. |
| Permiso `ACCESS_LOCAL_NETWORK` solo en debug | Android 17 lo exige para llegar al backend local (`10.0.2.2`); producción usa un servidor público. | Bajar `targetSdk` a 36: evita el permiso, pero deja la app en modo de compatibilidad. |

## Historial

| Sprint | Cambio |
|--------|--------|
| 1 | Diagramas de componentes, paquetes y clases de HU01/HU02; modelo de datos del backend y su cobertura en la app |
| 2 | Actualización con artistas y creación de álbum |
| 3 | Versión final |
