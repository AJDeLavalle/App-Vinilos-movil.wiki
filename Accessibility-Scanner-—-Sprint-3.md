Revisión con **Accessibility Scanner** en un teléfono físico de las 8 pantallas de la app, antes y después de los cambios de accesibilidad de T31 ([#105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105)). Tarea T33 ([#92](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/92)); complementa el [Recorrido con TalkBack](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) y los [Chequeos automáticos de accesibilidad](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3).

**En resumen:** el Scanner pasó de **14 a 22 sugerencias**. Las 8 nuevas tienen una sola causa: el texto «Ver detalles» de las tarjetas de las tres listas se ocultó a TalkBack, pero sigue visible, y el Scanner lo marca como «Texto no expuesto». Las demás pantallas quedaron igual.

**Después de los ajustes de T45** ([#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117)): el Scanner bajó a **10 sugerencias**, menos que antes de T31. Desaparecieron las 8 de «Ver detalles» y las 5 de descripciones repetidas; solo queda la advertencia general de Compose y el texto dentro de una portada. Ver [Después de los ajustes (T45)](#después-de-los-ajustes-t45).

## Entorno

| | |
|---|---|
| Dispositivo | Motorola Edge 40, Android 15 |
| Herramienta | Accessibility Scanner 2.5.1, función *Instantánea* |
| Antes | `vinilos-antes-release.apk` (sin T31) |
| Después | `vinilos-despues-release.apk` (con T31), instalado encima |
| Fecha | 26-nov-2026 |
| Datos | Los mismos en las dos rondas: álbum *Buscando América*, artista *Queen*, coleccionista *Manolo Bellon* |

## Resultados

| # | Pantalla | Antes | Después | Diferencia |
|---|---|:-:|:-:|---|
| 1 | Álbumes | 3 | 7 | +4 «Texto no expuesto: Ver detalles» |
| 2 | Detalle de álbum | 1 | 1 | = |
| 3 | Artistas | 2 | 4 | +2 «Texto no expuesto: Ver detalles» |
| 4 | Detalle de artista | 2 | 2 | = |
| 5 | Coleccionistas | 2 | 4 | +2 «Texto no expuesto: Ver detalles» |
| 6 | Detalle de coleccionista | 1 | 1 | = |
| 7 | Crear álbum | 1 | 1 | = |
| 8 | Asociar track | 2 | 2 | = |
| | **Total** | **14** | **22** | **+8** |

### Qué detectó en cada pantalla

| # | Pantalla | Antes | Después |
|---|---|---|---|
| 1 | Álbumes | Tipo de elemento no admitido · Texto no expuesto en la portada («AMERICA») · Descripción repetida en el título | Tipo de elemento no admitido · Texto no expuesto en la portada («DUCANDO») · **4× Texto no expuesto: «Ver detalles»** · Descripción repetida en el título |
| 2 | Detalle de álbum | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 3 | Artistas | Tipo de elemento no admitido · Descripción repetida en el título | Tipo de elemento no admitido · **2× Texto no expuesto: «Ver detalles»** · Descripción repetida en el título |
| 4 | Detalle de artista | Tipo de elemento no admitido · Descripción repetida en la pestaña «Álbumes» | Tipo de elemento no admitido · Descripción repetida en la pestaña «Álbumes» |
| 5 | Coleccionistas | Tipo de elemento no admitido · Descripción repetida en el título | Tipo de elemento no admitido · **2× Texto no expuesto: «Ver detalles»** · Descripción repetida en el título |
| 6 | Detalle de coleccionista | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 7 | Crear álbum | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 8 | Asociar track | Tipo de elemento no admitido · Descripción repetida en el botón «Asociar track» | Tipo de elemento no admitido · Descripción repetida en el botón «Asociar track» |

## Análisis

**Las 8 sugerencias nuevas.** En T31 el texto «Ver detalles» de las tarjetas se ocultó a TalkBack con `Modifier.clearAndSetSemantics {}`, para no repetirlo, porque la tarjeta ya anuncia la acción con su `onClickLabel`. El texto sigue visible: el Scanner lo reconoce en la imagen, no lo encuentra en el árbol de accesibilidad y lo marca una vez por tarjeta. Más que una pérdida de accesibilidad es una diferencia de criterio con el Scanner. Código: [`AlbumListScreen.kt:182`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/1883105a95c1515c2bbc1308c7589e6e66ca4f2f/app/src/main/java/co/edu/uniandes/vinilos/ui/albums/AlbumListScreen.kt#L182) · [`ArtistListScreen.kt:122`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/1883105a95c1515c2bbc1308c7589e6e66ca4f2f/app/src/main/java/co/edu/uniandes/vinilos/ui/artists/ArtistListScreen.kt#L122) · [`CollectorListScreen.kt:126`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/1883105a95c1515c2bbc1308c7589e6e66ca4f2f/app/src/main/java/co/edu/uniandes/vinilos/ui/collectors/CollectorListScreen.kt#L126).

**Ajuste aplicado en T45:** «Ver detalles» volvió a estar expuesto y solo se oculta el «›» decorativo; además se diferenciaron los textos repetidos. Resultado en [Después de los ajustes (T45)](#después-de-los-ajustes-t45).

**Sugerencias que no cambiaron:**
- *Tipo de elemento no admitido* sale en las 8 pantallas y en las dos versiones, y marca la pantalla completa (`[0,0][1080,2400]`). Es una advertencia general del Scanner sobre la raíz de Jetpack Compose, no un problema de una pantalla.
- *Descripción repetida* en los títulos de las listas, la pestaña «Álbumes» de la barra inferior y el botón «Asociar track»: el mismo texto aparece en dos elementos de la pantalla.
- *Texto no expuesto en la portada de Buscando América*: es texto dentro de la imagen de la portada, que ya tiene su descripción.

## Evidencia

Por cada pantalla: el resumen del Scanner (pantalla con los elementos marcados en naranja) y la lista de sugerencias. Clic en una imagen para verla en tamaño completo.

### 1. Álbumes

| Antes (3) | | Después (7) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/01-albumes-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias.png" width="160"></a><br><a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias-2.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias-2.png" width="160"></a> |

### 2. Detalle de álbum

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/02-detalle-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-sugerencias.png" width="160"></a> |

### 3. Artistas

| Antes (2) | | Después (4) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/03-artistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-sugerencias.png" width="160"></a> |

### 4. Detalle de artista

| Antes (2) | | Después (2) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/04-detalle-artista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-sugerencias.png" width="160"></a> |

### 5. Coleccionistas

| Antes (2) | | Después (4) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/05-coleccionistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-sugerencias.png" width="160"></a> |

### 6. Detalle de coleccionista

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/06-detalle-coleccionista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-sugerencias.png" width="160"></a> |

### 7. Crear álbum

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/07-crear-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-sugerencias.png" width="160"></a> |

### 8. Asociar track

| Antes (2) | | Después (2) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antes/08-asociar-track-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-sugerencias.png" width="160"></a> |

## Ejecución Antonio

Segunda ronda del Scanner en otro teléfono físico, para confirmar los resultados de la primera. Se usaron las mismas 8 pantallas y los mismos datos.

**En resumen:** el Scanner pasó de **16 a 23 sugerencias**. Se confirma la causa de la primera ronda: las sugerencias nuevas son «Texto no expuesto: Ver detalles» en las tarjetas de Álbumes (4), Artistas (2) y Coleccionistas (2). La diferencia de totales con la primera ronda está solo en el texto que el Scanner reconoce dentro de las portadas de Álbumes, que varía entre teléfonos. Las otras 7 pantallas dieron exactamente lo mismo.

### Entorno

| | |
|---|---|
| Dispositivo | POCO X7 Pro (`2412DPC0AG`), Android 16, HyperOS 3.0 · tema oscuro · fuente al 100 % |
| Herramienta | Accessibility Scanner 2.5.1 («Prueba de accesibilidad»), función *Instantánea* |
| Antes | APK *release* compilado desde el tag [`v3.0-sprint3-avance`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/v3.0-sprint3-avance) (`fa2b7a7`), sin T31 |
| Después | APK *release* compilado desde `develop` en [`6326c89`](https://github.com/AJDeLavalle/App-Vinilos-movil/commit/6326c89): T31 ([#105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105)), T32 ([#107](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/107)), `testTag` como `resource-id` ([#112](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/112)) y T44 ([#113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113)). Instalado encima del anterior |
| Backend | BackVynils en Heroku (el que usa el *build release*) |
| Fecha | 26-nov-2026 |
| Datos | Álbum *Buscando América*, artista *Queen*, coleccionista *Manolo Bellon*. El catálogo incluye además el álbum «Robo prueba Sprint 3» y su pista, que dejaron las pruebas con Robo |

### Resultados

| # | Pantalla | Antes | Después | Diferencia | Primera ronda (antes → después) |
|---|---|:-:|:-:|---|:-:|
| 1 | Álbumes | 5 | 8 | +4 «Texto no expuesto: Ver detalles», −1 texto de portada | 3 → 7 |
| 2 | Detalle de álbum | 1 | 1 | = | 1 → 1 |
| 3 | Artistas | 2 | 4 | +2 «Texto no expuesto: Ver detalles» | 2 → 4 |
| 4 | Detalle de artista | 2 | 2 | = | 2 → 2 |
| 5 | Coleccionistas | 2 | 4 | +2 «Texto no expuesto: Ver detalles» | 2 → 4 |
| 6 | Detalle de coleccionista | 1 | 1 | = | 1 → 1 |
| 7 | Crear álbum | 1 | 1 | = | 1 → 1 |
| 8 | Asociar track | 2 | 2 | = | 2 → 2 |
| | **Total** | **16** | **23** | **+7** | **14 → 22** |

#### Qué detectó en cada pantalla

| # | Pantalla | Antes | Después |
|---|---|---|---|
| 1 | Álbumes | Tipo de elemento no admitido · 3× Texto no expuesto en portadas («BuCANDO» y «AERRA» en *Buscando América*, «bodes» en *Poeta del pueblo*) · Descripción repetida en el título | Tipo de elemento no admitido · Texto no expuesto en la tarjeta de *Buscando América* (varios textos, incluido «BuCANDO») · Texto no expuesto en la portada de *Poeta del pueblo* («blodes») · **4× Texto no expuesto: «Ver detalles»** (`album_item_101`, `_102`, `_103` y `_1`) · Descripción repetida en el título |
| 2 | Detalle de álbum | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 3 | Artistas | Tipo de elemento no admitido · Descripción repetida en el título | Tipo de elemento no admitido · **2× Texto no expuesto: «Ver detalles»** (`artist_item_100`, `_101`) · Descripción repetida en el título |
| 4 | Detalle de artista | Tipo de elemento no admitido · Descripción repetida en la pestaña «Álbumes» | Tipo de elemento no admitido · Descripción repetida en la pestaña «Álbumes» (`nav_albums_tab`) |
| 5 | Coleccionistas | Tipo de elemento no admitido · Descripción repetida en el título | Tipo de elemento no admitido · **2× Texto no expuesto: «Ver detalles»** (`collector_item_100`, `_101`) · Descripción repetida en el título |
| 6 | Detalle de coleccionista | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 7 | Crear álbum | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 8 | Asociar track | Tipo de elemento no admitido · Descripción repetida en el botón «Asociar track» | Tipo de elemento no admitido · Descripción repetida en el botón «Asociar track» (`associate_track_save`) |

#### Comparación con la primera ronda

- **Se confirma el hallazgo principal.** Las 8 sugerencias «Texto no expuesto: Ver detalles» salen igual en los dos teléfonos y tienen la causa descrita en el [Análisis](#análisis).
- **Lo único que cambia es el texto dentro de las portadas.** El Scanner reconoce texto en la imagen (OCR) y el resultado depende del teléfono, la resolución y el tema: aquí leyó un fragmento más en la ronda *antes* y uno menos en la *después*. No depende del código de la app; esas portadas ya tienen su descripción.
- **Nuevo en el después:** gracias a [#112](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/112), el Scanner identifica cada elemento por su `resource-id` (`album_item_100`, `nav_albums_tab`…) en lugar de solo coordenadas, lo que facilita ubicar cada sugerencia en el código.

### Android Lint (antes y después)

`./gradlew :app:lintDebug` sobre las mismas dos versiones, con todas las comprobaciones activas (`checkAllWarnings = true`, `abortOnError = true`):

| Versión | Hallazgos totales | Categoría Accessibility |
|---|:-:|:-:|
| Antes (`v3.0-sprint3-avance`) | 0 | 0 |
| Después (`develop` `6326c89`) | 0 | 0 |

[`app/lint.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/app/lint.xml) solo ignora `GradleDependency`, `NewerVersionAvailable`, `AndroidGradlePluginVersion` y `DuplicateStrings`; ninguna es de accesibilidad. Las reglas de accesibilidad de Lint (por ejemplo `ContentDescription` o `LabelFor`) revisan sobre todo layouts XML de Views; como las 8 pantallas son de Jetpack Compose, la cobertura de accesibilidad de la interfaz la dan el Scanner, TalkBack y los [Chequeos automáticos](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3).

El recorrido con TalkBack de esta tarea está en [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3).

### Evidencia

Por cada pantalla: el resumen del Scanner y la lista de sugerencias (dos capturas cuando la lista no cabe en una). Clic en una imagen para verla en tamaño completo.

#### 1. Álbumes

| Antes (5) | | Después (8) | | |
|:-:|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/01-albumes-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/01-albumes-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/01-albumes-sugerencias-2.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/01-albumes-sugerencias-2.png" width="160"></a> |

#### 2. Detalle de álbum

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/02-detalle-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/02-detalle-album-sugerencias.png" width="160"></a> |

#### 3. Artistas

| Antes (2) | | Después (4) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/03-artistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/03-artistas-sugerencias.png" width="160"></a> |

#### 4. Detalle de artista

| Antes (2) | | Después (2) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/04-detalle-artista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/04-detalle-artista-sugerencias.png" width="160"></a> |

#### 5. Coleccionistas

| Antes (2) | | Después (4) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/05-coleccionistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/05-coleccionistas-sugerencias.png" width="160"></a> |

#### 6. Detalle de coleccionista

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/06-detalle-coleccionista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/06-detalle-coleccionista-sugerencias.png" width="160"></a> |

#### 7. Crear álbum

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/07-crear-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/07-crear-album-sugerencias.png" width="160"></a> |

#### 8. Asociar track

| Antes (2) | | Después (2) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/antes/08-asociar-track-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/antonio/despues/08-asociar-track-sugerencias.png" width="160"></a> |

## Después de los ajustes (T45)

Se repitió solo la ronda *después* en el mismo teléfono (Motorola Edge 40, Android 15) y con los mismos datos, con un APK *release* que incluye los ajustes de T45 ([#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117)). La ronda *antes* sigue siendo la línea base. 27-nov-2026.

### Qué cambió en la app

| Hallazgo | Ajuste | Código |
|---|---|---|
| «Texto no expuesto: Ver detalles» (+8) | El texto «Ver detalles» queda expuesto y TalkBack lo lee dentro de la tarjeta; solo se oculta el «›» decorativo. Un componente compartido por las 3 listas. | [`ViewDetailsLink.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/java/co/edu/uniandes/vinilos/ui/common/ViewDetailsLink.kt) |
| Título de la lista igual a su pestaña | «Álbumes» → **Catálogo de álbumes**, «Artistas» → **Lista de artistas**, «Coleccionistas» → **Lista de coleccionistas** (las pestañas no cambian) | [`strings.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/res/values/strings.xml) |
| Sección de Detalle de artista igual a la pestaña «Álbumes» | «Álbumes» → **Discografía** | [`strings.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/res/values/strings.xml) |
| Botón de Asociar track igual al título | «Asociar track» → **Guardar track** (como «Guardar álbum») | [`strings.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/res/values/strings.xml) |

### Resultados

| # | Pantalla | Antes | Después de T31 | **Después de T45** | Qué queda |
|---|---|:-:|:-:|:-:|---|
| 1 | Álbumes | 3 | 7 | **3** | Tipo de elemento no admitido · 2× Texto no expuesto en la portada de *Buscando América* («DUCANDO», «AMERICA») |
| 2 | Detalle de álbum | 1 | 1 | **1** | Tipo de elemento no admitido |
| 3 | Artistas | 2 | 4 | **1** | Tipo de elemento no admitido |
| 4 | Detalle de artista | 2 | 2 | **1** | Tipo de elemento no admitido |
| 5 | Coleccionistas | 2 | 4 | **1** | Tipo de elemento no admitido |
| 6 | Detalle de coleccionista | 1 | 1 | **1** | Tipo de elemento no admitido |
| 7 | Crear álbum | 1 | 1 | **1** | Tipo de elemento no admitido |
| 8 | Asociar track | 2 | 2 | **1** | Tipo de elemento no admitido |
| | **Total** | **14** | **22** | **10** | |

- **Desaparecieron las 8 «Ver detalles»** y las **5 descripciones repetidas** (títulos de las 3 listas, sección del detalle de artista y botón de Asociar track).
- **Tipo de elemento no admitido** sigue en las 8 pantallas: es la raíz de Jetpack Compose y, como dice el issue, no se corrige.
- **Texto de la portada de *Buscando América***: ahora el Scanner lo reporta como 2 sugerencias sobre el mismo elemento (`album_item_100`) en lugar de 1. Es el mismo hallazgo de antes: texto dentro de la imagen, que ya tiene su descripción; el reconocimiento de texto en imágenes varía entre corridas (ver la [comparación con la segunda ronda](#comparación-con-la-primera-ronda)).

Pruebas del cambio: unitarias, Lint en 0 y las 77 E2E en API 37 en verde (incluidos los chequeos de semántica y de ATF).

### Evidencia

#### 1. Álbumes

| Después de T31 (7) | | Después de T45 (3) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias.png" width="160"></a><br><a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias-2.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias-2.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-sugerencias.png" width="160"></a> |

#### 2. Detalle de álbum

| Después de T31 (1) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-sugerencias.png" width="160"></a> |

#### 3. Artistas

| Después de T31 (4) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-sugerencias.png" width="160"></a> |

#### 4. Detalle de artista

| Después de T31 (2) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-sugerencias.png" width="160"></a> |

#### 5. Coleccionistas

| Después de T31 (4) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-sugerencias.png" width="160"></a> |

#### 6. Detalle de coleccionista

| Después de T31 (1) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-sugerencias.png" width="160"></a> |

#### 7. Crear álbum

| Después de T31 (1) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-sugerencias.png" width="160"></a> |

#### 8. Asociar track

| Después de T31 (2) | | Después de T45 (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-sugerencias.png" width="160"></a> |

