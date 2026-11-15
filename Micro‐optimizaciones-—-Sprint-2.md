# Micro-optimizaciones — Sprint 2

> **Estado:** Sprint 2. Cada optimización indica qué cambia, dónde, por qué mejora, en qué PR entró y cómo se verificó. Las mediciones comparativas por HU están en el reporte de perfilamiento (ver [Estrategia de Pruebas, sección 6](Estrategia-de-Pruebas-—-Sprint-2#6-análisis-de-desempeño)).

Ruta base del código: `app/src/main/java/co/edu/uniandes/vinilos/`. Los PR están en [AJDeLavalle/App-Vinilos-movil](https://github.com/AJDeLavalle/App-Vinilos-movil).

| Sección | PR | Tema |
|---|---|---|
| 1 a 4 | [#74](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/74) | Lint, código Kotlin y Compose |
| 5 | [#79](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/79) | R8 |
| 6 | [#76](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/76) | ANR |
| 7 | [#78](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/78) | Memoria |

## 1. Resumen

| Optimización | Dónde | Efecto |
|---|---|---|
| Lint con todas las comprobaciones | `app/build.gradle.kts`, `app/lint.xml` | 36 advertencias a 0; detectó un cierre en Android 5.1 |
| `String.CASE_INSENSITIVE_ORDER` | `ArtistServiceAdapter` | Sin cadena nueva por comparación |
| Índice de premios | `ArtistServiceAdapter` | O(n·m) a O(n+m) |
| `getOrPut` en lugar de `putIfAbsent` | `ArtistServiceAdapter` | Compatible con API 22 |
| `contentType` en `LazyColumn` | Pantallas de detalle | Reutiliza composiciones |
| `remember(album)` | `AlbumListScreen` | No rehace el subtítulo en cada recomposición |
| R8 | `app/build.gradle.kts`, `keepRules/rules.keep` | APK de 8,2 MB a 1,7 MB |
| Red en paralelo y StrictMode | `ArtistServiceAdapter`, `CollectorServiceAdapter`, `VinilosApplication` | Menos espera y control de ANR |
| Caché, un solo cliente HTTP y Coil | `data/cache`, `AppContainer`, `VinilosApplication` | Menos peticiones y memoria acotada |

## 2. Lint

Se activó `checkAllWarnings` y `abortOnError`, y los reportes quedan en [`docs/desempeno/sprint-2/lint/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/desempeno/sprint-2/lint) (`antes-lint.txt` y `despues-lint.txt`). Con la configuración por defecto eran 34 advertencias; con todas las comprobaciones, 36. Después: 0.

```kotlin
lint {
    checkAllWarnings = true
    abortOnError = true
    lintConfig = file("lint.xml")
    htmlReport = true
    xmlReport = true
}
```

| Comprobación | Antes | Acción | Por qué |
|---|---:|---|---|
| `UnusedResources` | 7 | Se quitan 7 colores de la plantilla | Recursos sin referencias aumentan el APK sin aportar nada |
| `RedundantLabel` | 1 | Se quita la etiqueta de `MainActivity` | Es igual a la de la app |
| `PluralsCandidate` y `DuplicateStrings` | 3 + 1 | "admite hasta %d caracteres" pasa a plurales compartidos por los dos formularios | Un texto por idioma y concordancia correcta |
| `UnusedAttribute` | 8 | `tools:targetApi` | El ícono usa atributos de API 24 (en API 22 AGP genera un PNG) y `usesCleartextTraffic` es de API 23 (en API 22 el tráfico en claro ya está permitido) |
| `GradleDependency`, `NewerVersionAvailable`, `AndroidGradlePluginVersion` | 15 | Se ignoran en `lint.xml` | Las versiones mayores cambian la API y las recientes de AndroidX y Compose pueden subir el minSdk por encima de 22 |
| `DuplicateStrings` ("Álbumes") | 1 | Se ignora | Son textos distintos que hoy coinciden |
| Total | 36 | | 0 después |

Las ignoradas llevan su razón en el propio `lint.xml`:

```xml
<issue id="GradleDependency" severity="ignore" />
<issue id="NewerVersionAvailable" severity="ignore" />
<issue id="AndroidGradlePluginVersion" severity="ignore" />
```

**Verificación:** `lintDebug` reporta 0 advertencias (`despues-lint.txt`: "No issues found"). `antes-lint.txt` corresponde a la configuración por defecto (34 advertencias: 7 + 6 + 2 de dependencias y AGP, 3 `PluralsCandidate`, 1 `RedundantLabel`, 8 `UnusedAttribute` y 7 `UnusedResources`); las 2 `DuplicateStrings` solo aparecen con `checkAllWarnings`, lo que da las 36 de la tabla.

## 3. Código Kotlin

Todo en `data/remote/ArtistServiceAdapter.kt`. Pruebas en `ArtistServiceAdapterTest`. Verificación común: `testDebugUnitTest` 91 de 91 en el PR #74, con 2 pruebas nuevas.

### 3.1 Orden sin distinguir mayúsculas

`sortedBy { it.name.lowercase() }` crea una cadena nueva en cada comparación. `String.CASE_INSENSITIVE_ORDER` compara los caracteres directamente.

```kotlin
// CASE_INSENSITIVE_ORDER compara sin crear una cadena en minúsculas en cada comparación.
(musicians + bands).sortedWith(compareBy(String.CASE_INSENSITIVE_ORDER) { it.name })
```

### 3.2 Índice de premios O(n+m)

Antes, cada premiación del artista recorría todos los premios y sus premiaciones: O(n·m). Ahora se construye un mapa id de premiación a premio una sola vez por artista y cada consulta es O(1).

```kotlin
internal fun List<PrizeDto>.indexByAward(): Map<Int, PrizeDto> = buildMap {
    for (prize in this@indexByAward) {
        prize.performerPrizes.orEmpty().forEach { award -> award.id?.let { getOrPut(it) { prize } } }
    }
}
```

Prueba: `indicePorPremiacion_ubicaCadaPremiacionEnSuPremio`.

### 3.3 `getOrPut` en lugar de `putIfAbsent`

Lint detectó, durante este mismo PR, que `Map.putIfAbsent` requiere API 24 (error `NewApi`) y habría cerrado la app en Android 5.1. `getOrPut` es de la biblioteca estándar de Kotlin y funciona en API 22. Es la razón por la que las pruebas corren también en un emulador API 22.

### 3.4 Subtítulo sin listas intermedias

`Album.subtitle()` se reescribió sin listas intermedias (`domain/model/Album.kt`).

## 4. Compose

### 4.1 `contentType` en `LazyColumn`

Los detalles de álbum, artista y coleccionista mezclan filas de distinto tipo (intérpretes, tracks, comentarios, premios). Con `contentType`, Compose reutiliza la composición entre elementos del mismo tipo en lugar de descartarla.

```kotlin
items(album.comments, key = { "comment_${it.id}" }, contentType = { "comment" }) { comment -> CommentRow(comment) }
```

Archivos: `ui/detail/AlbumDetailScreen.kt`, `ui/artists/ArtistDetailScreen.kt`, `ui/collectors/CollectorDetailScreen.kt`.

### 4.2 `remember(album)`

El subtítulo de cada fila del catálogo concatena intérpretes y año. Con `remember(album)` se calcula una vez por álbum y no en cada recomposición.

```kotlin
text = remember(album) { album.subtitle(" · ") }.ifBlank { stringResource(R.string.album_unknown_artist) },
```

Archivo: `ui/albums/AlbumListScreen.kt`.

**Verificación de las secciones 3 y 4:** Espresso en API 29: `ArtistListTest` (4), `CreateAlbumTest` (10), `CollectorTest` (7), `AlbumCatalogTest` (5) y `ArtistDetailTest` (5), todas en verde.

## 5. R8 (PR #79)

R8 estaba desactivado porque el APK release se cerraba al abrir con `IllegalAccessError` en `OkHttpClient`. Se reactivó con R8 completo y una regla para los DTO: Gson los llena por reflexión y, sin la regla, R8 renombra sus campos y las respuestas llegan vacías. Retrofit, OkHttp y Coil traen sus propias reglas.

```kotlin
release {
    optimization {
        enable = true
    }
}
```

```
-keep class co.edu.uniandes.vinilos.data.remote.dto.** { *; }
```

Archivos: `app/build.gradle.kts` y [`app/src/main/keepRules/rules.keep`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/src/main/keepRules/rules.keep).

| APK release | Tamaño |
|---|---:|
| Sin R8 (develop) | 8,2 MB |
| Con R8 | 1,7 MB |

**Verificación:** APK release compilado contra BackVynils local e instalado en Android 5.1 (API 22). Recorrido completo sin cierres: catálogo, detalle de álbum, detalle de Queen, detalle de coleccionista y formulario de crear álbum. Con el PR #81 se verificó de nuevo el APK release contra Heroku en API 22.

## 6. Prácticas contra ANR (PR #76)

Un ANR ocurre cuando el hilo principal queda bloqueado (por ejemplo, por red o disco) unos segundos. La app ya evitaba el problema y este PR reduce la espera y agrega un control.

### 6.1 Lo que ya estaba bien

- Los repositorios hacen la red en `withContext(Dispatchers.IO)`.
- Los ViewModels lanzan las cargas en `viewModelScope`, que se cancela al destruir el ViewModel.

```kotlin
override suspend fun getArtists(): List<Artist> = withContext(ioDispatcher) {
    listCache.getOrLoad(Unit) { serviceAdapter.getArtists() }
}
```

### 6.2 Peticiones en paralelo

`/musicians` y `/bands` son independientes. Se piden con `async` dentro de `coroutineScope`: el listado de artistas y el selector de artista de crear álbum esperan una sola ida y vuelta en lugar de dos.

```kotlin
suspend fun getArtists(): List<Artist> = coroutineScope {
    val musiciansRequest = async { api.getMusicians() }
    val bandsRequest = async { api.getBands() }
    val musicians = musiciansRequest.await().mapNotNull { it.toDomain(ArtistType.MUSICIAN, emptyList()) }
    val bands = bandsRequest.await().mapNotNull { it.toDomain(ArtistType.BAND, emptyList()) }
    ...
}
```

En el detalle del coleccionista, sus álbumes se piden en paralelo con el coleccionista. Si no tiene colección, la respuesta se ignora aunque falle. Un 404 del coleccionista cancela la otra petición y sigue lanzando `CollectorNotFoundException`.

```kotlin
val albumsRequest = async { runCatching { api.getCollectorAlbums(collectorId) } }
val dto = try {
    api.getCollector(collectorId)
} catch (e: HttpException) {
    albumsRequest.cancel()
    if (e.code() == 404) throw CollectorNotFoundException(collectorId) else throw e
}
```

`coroutineScope` es concurrencia estructurada: si una petición falla o la pantalla se cierra, la otra se cancela y el ViewModel recibe la excepción como antes.

### 6.3 StrictMode en debug

Registra en logcat (etiqueta `StrictMode`) cualquier acceso a red o disco en el hilo principal, y las fugas de `Closeable` y de actividades. Sirve para vigilar que la red siga en `Dispatchers.IO` a medida que se agregan pantallas. Solo está activo en debug.

```kotlin
StrictMode.setThreadPolicy(
    StrictMode.ThreadPolicy.Builder()
        .detectNetwork()
        .detectDiskReads()
        .detectDiskWrites()
        .penaltyLog()
        .build(),
)
```

Archivo: `VinilosApplication.kt`.

### 6.4 Verificación

- Prueba de paralelismo `listado_pideMusicosYBandasEnParalelo`: sirve las dos respuestas con 600 ms de retraso y comprueba que el total queda por debajo de 1.100 ms (en serie serían 1.200 ms o más).
- Las pruebas del adapter responden por ruta (`MockWebServer.respondByPath`): con peticiones en paralelo, una cola de respuestas podría cruzarlas.
- `testDebugUnitTest`: 92 de 92. `lintDebug`: 0 advertencias.
- Espresso en API 29: `ArtistListTest` (4), `CollectorTest` (7), `CreateAlbumTest` (10) y `ArtistDetailTest` (5), en verde.
- StrictMode: 0 violaciones al recorrer catálogo, detalle, artistas, coleccionistas y crear álbum en API 29.

## 7. Prácticas de memoria (PR #78)

### 7.1 `MemoryCache`: LRU con vencimiento

`data/cache/MemoryCache.kt`. Guarda como máximo `maxEntries` elementos y descarta el usado hace más tiempo (LRU, con un `LinkedHashMap` en orden de acceso). Cada elemento vence a los 2 minutos, porque otros usuarios editan los datos en el backend. Es segura entre hilos (`@Synchronized`).

```kotlin
private val entries = object : LinkedHashMap<K, Entry<V>>(16, 0.75f, true) {
    override fun removeEldestEntry(eldest: MutableMap.MutableEntry<K, Entry<V>>) = size > maxEntries
}
```

```kotlin
suspend fun <K : Any, V : Any> MemoryCache<K, V>.getOrLoad(key: K, load: suspend () -> V): V =
    this[key] ?: load().also { this[key] = it }
```

Los errores no se guardan: si `load()` lanza, no se escribe nada y "Reintentar" siempre vuelve a consultar. Los tres repositorios la usan en las lecturas, con una caché para el listado (1 elemento) y otra para los detalles (20 elementos), y un vencimiento de 2 minutos:

```kotlin
internal const val CACHE_TTL_MILLIS = 2 * 60 * 1000L
```

Volver a un álbum, abrir el formulario de asociar track (que pedía otra vez el álbum) o regresar a un listado ya no repite la consulta.

### 7.2 Invalidación en cada escritura

| Escritura | Qué se invalida |
|---|---|
| Asociar un track | El detalle de ese álbum y el catálogo |
| Crear un álbum | El catálogo y las cachés de artistas y coleccionistas |
| Asociar un artista a un álbum | El detalle del álbum, el catálogo y las cachés de artistas y coleccionistas |

```kotlin
override suspend fun addTrack(albumId: Int, track: NewTrack): Track = withContext(ioDispatcher) {
    serviceAdapter.addTrack(albumId, track).also {
        detailCache.remove(albumId)
        listCache.clear()
    }
}
```

`AppContainer` conecta los repositorios con `onAlbumsChanged`, que limpia las cachés de artistas y coleccionistas.

### 7.3 Un solo `Retrofit` y un solo `OkHttpClient`

Antes, `AppContainer` creaba uno por servicio: tres pools de conexiones y tres pools de hilos. Ahora los tres servicios comparten uno, y la conexión con el backend se reutiliza entre pantallas.

```kotlin
private val retrofit: Retrofit by lazy { createRetrofit(baseUrl) }
```

### 7.4 Coil

`VinilosApplication` implementa `ImageLoaderFactory`:

| Ajuste | Valor | Por qué |
|---|---|---|
| Caché en memoria | 15 % de la memoria de la app (25 % por defecto) | Menos memoria retenida |
| Caché en disco | 50 MB | Las portadas no se descargan de nuevo al reabrir la app |
| `allowRgb565` | activado | 2 bytes por píxel en portadas sin transparencia, en lugar de 4 |
| `respectCacheHeaders` | desactivado | Se ignoran las cabeceras de caché del servidor de cada portada, que a veces la prohíben |

```kotlin
override fun newImageLoader(): ImageLoader = ImageLoader.Builder(this)
    .memoryCache { MemoryCache.Builder(this).maxSizePercent(0.15).build() }
    .diskCache {
        DiskCache.Builder()
            .directory(cacheDir.resolve("image_cache"))
            .maxSizeBytes(50L * 1024 * 1024)
            .build()
    }
    .allowRgb565(true)
    .respectCacheHeaders(false)
    .build()
```

### 7.5 `onTrimMemory`

Con la app en segundo plano, si Android pide memoria se sueltan las cachés de datos; se llenan de nuevo al volver. Coil hace lo mismo con las imágenes.

```kotlin
override fun onTrimMemory(level: Int) {
    super.onTrimMemory(level)
    if (level >= ComponentCallbacks2.TRIM_MEMORY_BACKGROUND) container.clearCaches()
}
```

### 7.6 Verificación

- `testDebugUnitTest`: 100 de 100, con 8 pruebas nuevas: `MemoryCacheTest` (vencimiento, descarte LRU, `getOrLoad` sin guardar errores, invalidación) y `AlbumRepositoryCacheTest` (contra `MockWebServer`, cuenta las peticiones reales).
- `lintDebug`: 0 advertencias. Espresso en API 29: 43 de 43.
- Prueba manual contra BackVynils local en API 29: se abrió el detalle de Queen, se creó "Innuendo" para Queen y el catálogo y el detalle de Queen lo muestran. En el log de OkHttp, `/bands/101` se pidió antes y después de crear (por la invalidación); `/musicians` y `/bands` se pidieron una sola vez, aunque el formulario los volvió a cargar.

## 8. Efecto medido

El efecto conjunto de estas optimizaciones se midió en tres emuladores, una vez antes de aplicarlas y otra después. El detalle está en el [Reporte de Perfilamiento — Sprint 2](Reporte-de-Perfilamiento-—-Sprint-2).

| Métrica (APK `perfil`) | API 22 | API 29 | API 37 |
|---|---|---|---|
| Memoria por HU | −33 % a −48 % (heap de Java) | −14 % a −24 % (PSS) | −13 % a −24 % (PSS) |
| Memoria tras 5 vueltas | 19,6 → 11,1 MB | 72,4 → 56,5 MB | 68,8 → 50,6 MB |
| Arranque en frío | 231 → 202 ms | 251 → 204 ms | 312 → 260 ms |
| Tirones en detalle de álbum / artistas | Sin dato en Android 5.1 | 22,5 % → 0 % / 88,9 % → 0 % | 4,7 % → 4,1 % / 8,0 % → 3,8 % |

La caché de #78 cambia memoria por red a propósito. En el Profiler de API 37, con el APK de depuración, la memoria del "después" llega a ser hasta 9,6 MB mayor. En el Network Inspector, la segunda visita a un álbum o artista ya no hace petición.
