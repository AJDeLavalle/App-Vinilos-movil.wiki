Revisión con **Accessibility Scanner** en teléfonos físicos de las 8 pantallas de la app. Tarea T33 ([#92](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/92)) y sus ajustes, T45 ([#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117)); complementa el [Recorrido con TalkBack](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) y los [Chequeos automáticos de accesibilidad](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3).

Hay dos rondas:

- **Ronda 1 — ajustes de T45** (Motorola Edge 40): *antes* es la app con T31 ([#105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105)) y *después* es la app con los ajustes de T45 ([#118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118)).
- **[Ronda 2 — Ejecución Antonio](#ejecución-antonio)** (POCO X7 Pro): *antes* es la app sin T31 y *después* es la app con T31. Es la que muestra cómo T31 subió las sugerencias y por qué se abrió T45.

**En resumen:** con T31 el Scanner marcaba **22 sugerencias**; con los ajustes de T45 bajó a **10**. Desaparecieron las 8 «Texto no expuesto: Ver detalles» y las 5 descripciones repetidas. Solo queda la advertencia general de Jetpack Compose y el texto dentro de una portada.

## Entorno

| | |
|---|---|
| Dispositivo | Motorola Edge 40, Android 15 |
| Herramienta | Accessibility Scanner 2.5.1, función *Instantánea* |
| Antes | App con T31 (`vinilos-despues-release.apk`), 26-nov-2026 |
| Después | APK *release* con los ajustes de T45 (rama `fix/T45-ajustes-scanner`, [#118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118)), 27-nov-2026 |
| Datos | Los mismos en las dos rondas: álbum *Buscando América*, artista *Queen*, coleccionista *Manolo Bellon* |

## Qué cambió en la app (T45)

| Hallazgo | Ajuste | Código |
|---|---|---|
| «Texto no expuesto: Ver detalles» (8) | El texto «Ver detalles» queda expuesto y TalkBack lo lee dentro de la tarjeta; solo se oculta el «›» decorativo. Un componente compartido por las 3 listas. | [`ViewDetailsLink.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/java/co/edu/uniandes/vinilos/ui/common/ViewDetailsLink.kt) |
| Título de la lista igual a su pestaña | «Álbumes» → **Catálogo de álbumes**, «Artistas» → **Lista de artistas**, «Coleccionistas» → **Lista de coleccionistas** (las pestañas no cambian) | [`strings.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/res/values/strings.xml) |
| Sección de Detalle de artista igual a la pestaña «Álbumes» | «Álbumes» → **Discografía** | [`strings.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/res/values/strings.xml) |
| Botón de Asociar track igual al título | «Asociar track» → **Guardar track** (como «Guardar álbum») | [`strings.xml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/b83fd24/app/src/main/res/values/strings.xml) |

Pruebas del cambio: unitarias, Lint en 0 y las 77 E2E en API 37 en verde (incluidos los chequeos de semántica y de ATF).

## Resultados

| # | Pantalla | Antes (T31) | Después (T45) | Diferencia |
|---|---|:-:|:-:|---|
| 1 | Álbumes | 7 | 3 | −4 «Ver detalles», −1 título repetido, +1 texto de portada |
| 2 | Detalle de álbum | 1 | 1 | = |
| 3 | Artistas | 4 | 1 | −2 «Ver detalles», −1 título repetido |
| 4 | Detalle de artista | 2 | 1 | −1 sección repetida |
| 5 | Coleccionistas | 4 | 1 | −2 «Ver detalles», −1 título repetido |
| 6 | Detalle de coleccionista | 1 | 1 | = |
| 7 | Crear álbum | 1 | 1 | = |
| 8 | Asociar track | 2 | 1 | −1 botón repetido |
| | **Total** | **22** | **10** | **−12** |

### Qué detectó en cada pantalla

| # | Pantalla | Antes (T31) | Después (T45) |
|---|---|---|---|
| 1 | Álbumes | Tipo de elemento no admitido · Texto no expuesto en la portada («DUCANDO») · **4× Texto no expuesto: «Ver detalles»** · **Descripción repetida en el título** | Tipo de elemento no admitido · 2× Texto no expuesto en la portada de *Buscando América* («DUCANDO», «AMERICA») |
| 2 | Detalle de álbum | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 3 | Artistas | Tipo de elemento no admitido · **2× Texto no expuesto: «Ver detalles»** · **Descripción repetida en el título** | Tipo de elemento no admitido |
| 4 | Detalle de artista | Tipo de elemento no admitido · **Descripción repetida en la pestaña «Álbumes»** | Tipo de elemento no admitido |
| 5 | Coleccionistas | Tipo de elemento no admitido · **2× Texto no expuesto: «Ver detalles»** · **Descripción repetida en el título** | Tipo de elemento no admitido |
| 6 | Detalle de coleccionista | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 7 | Crear álbum | Tipo de elemento no admitido | Tipo de elemento no admitido |
| 8 | Asociar track | Tipo de elemento no admitido · **Descripción repetida en el botón «Asociar track»** | Tipo de elemento no admitido |

## Análisis

**«Texto no expuesto: Ver detalles».** En T31 el texto «Ver detalles ›» de las tarjetas se ocultó a TalkBack con `Modifier.clearAndSetSemantics {}`, para no repetirlo, porque la tarjeta ya anuncia la acción con su `onClickLabel`. Pero el texto seguía visible: el Scanner lo reconoce en la imagen, no lo encuentra en el árbol de accesibilidad y lo marca una vez por tarjeta. En T45 el texto volvió a estar expuesto y solo se oculta el «›».

**Descripciones repetidas.** El Scanner avisa cuando dos elementos de la misma pantalla tienen el mismo texto: los títulos de las listas eran iguales a sus pestañas, la sección «Álbumes» del detalle de artista era igual a la pestaña, y el botón de Asociar track repetía el título de la pantalla. En T45 se cambiaron esos textos, sin tocar las pestañas.

**Lo que queda:**
- *Tipo de elemento no admitido* sale en las 8 pantallas y marca la pantalla completa (`[0,0][1080,2400]`). Es una advertencia general del Scanner sobre la raíz de Jetpack Compose; como dice el issue, no se corrige.
- *Texto no expuesto en la portada de Buscando América*: es texto dentro de la imagen de la portada, que ya tiene su descripción. En la ronda *después* el Scanner lo reportó como 2 sugerencias sobre el mismo elemento (`album_item_100`) en lugar de 1; el reconocimiento de texto en imágenes varía entre corridas y teléfonos (ver la [comparación de la ronda 2](#comparación-con-la-primera-ronda)).

## Evidencia

Por cada pantalla: el resumen del Scanner (pantalla con los elementos marcados en naranja) y la lista de sugerencias. Clic en una imagen para verla en tamaño completo.

### 1. Álbumes

| Antes (7) | | Después (3) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias.png" width="160"></a><br><a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias-2.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/01-albumes-sugerencias-2.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/01-albumes-sugerencias.png" width="160"></a> |

### 2. Detalle de álbum

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/02-detalle-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/02-detalle-album-sugerencias.png" width="160"></a> |

### 3. Artistas

| Antes (4) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/03-artistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/03-artistas-sugerencias.png" width="160"></a> |

### 4. Detalle de artista

| Antes (2) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/04-detalle-artista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/04-detalle-artista-sugerencias.png" width="160"></a> |

### 5. Coleccionistas

| Antes (4) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/05-coleccionistas-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/05-coleccionistas-sugerencias.png" width="160"></a> |

### 6. Detalle de coleccionista

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/06-detalle-coleccionista-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/06-detalle-coleccionista-sugerencias.png" width="160"></a> |

### 7. Crear álbum

| Antes (1) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/07-crear-album-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/07-crear-album-sugerencias.png" width="160"></a> |

### 8. Asociar track

| Antes (2) | | Después (1) | |
|:-:|:-:|:-:|:-:|
| <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues/08-asociar-track-sugerencias.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-resumen.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-resumen.png" width="160"></a> | <a href="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-sugerencias.png"><img src="https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/scanner/despues-t45/08-asociar-track-sugerencias.png" width="160"></a> |

## Ejecución Antonio

Segunda ronda del Scanner en otro teléfono físico, para confirmar los resultados de la primera ronda con T31 (Motorola Edge 40: 22 sugerencias, 7 en Álbumes). Se usaron las mismas 8 pantallas y los mismos datos.

**En resumen:** el Scanner pasó de **16 a 23 sugerencias**. Se confirma la causa de la primera ronda: las sugerencias nuevas son «Texto no expuesto: Ver detalles» en las tarjetas de Álbumes (4), Artistas (2) y Coleccionistas (2). La diferencia de totales con la primera ronda (estado con T31) está solo en el texto que el Scanner reconoce dentro de las portadas de Álbumes, que varía entre teléfonos. Las otras 7 pantallas dieron exactamente lo mismo.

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

| # | Pantalla | Antes | Después | Diferencia |
|---|---|:-:|:-:|---|
| 1 | Álbumes | 5 | 8 | +4 «Texto no expuesto: Ver detalles», −1 texto de portada |
| 2 | Detalle de álbum | 1 | 1 | = |
| 3 | Artistas | 2 | 4 | +2 «Texto no expuesto: Ver detalles» |
| 4 | Detalle de artista | 2 | 2 | = |
| 5 | Coleccionistas | 2 | 4 | +2 «Texto no expuesto: Ver detalles» |
| 6 | Detalle de coleccionista | 1 | 1 | = |
| 7 | Crear álbum | 1 | 1 | = |
| 8 | Asociar track | 2 | 2 | = |
| | **Total** | **16** | **23** | **+7** |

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
- **Lo único que cambia es el texto dentro de las portadas.** El Scanner reconoce texto en la imagen (OCR) y el resultado depende del teléfono, la resolución y el tema: con T31, aquí Álbumes tuvo 8 sugerencias y en la primera ronda (estado con T31 en el Motorola Edge 40) 7, por un texto de portada más. No depende del código de la app; esas portadas ya tienen su descripción.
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
