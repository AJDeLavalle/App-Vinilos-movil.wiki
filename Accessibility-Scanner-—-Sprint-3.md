# Accessibility Scanner — Sprint 3

Revisión con **Accessibility Scanner** en un teléfono físico de las 8 pantallas de la app, antes y después de los cambios de accesibilidad de T31 ([#105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105)). Tarea T33 ([#92](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/92)); complementa el [Recorrido con TalkBack](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) y los [Chequeos automáticos de accesibilidad](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3).

**En resumen:** el Scanner pasó de **14 a 22 sugerencias**. Las 8 nuevas tienen una sola causa: el texto «Ver detalles» de las tarjetas de las tres listas se ocultó a TalkBack, pero sigue visible, y el Scanner lo marca como «Texto no expuesto». Las demás pantallas quedaron igual.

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

**Posible ajuste:** quitar `clearAndSetSemantics {}` de esas tres líneas. TalkBack leería «Ver detalles» dentro de la tarjeta y el Scanner dejaría de marcarlo; el total volvería a 14.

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

En Álbumes (después) la lista de 7 sugerencias no cabía en una captura; la segunda imagen muestra el final.
