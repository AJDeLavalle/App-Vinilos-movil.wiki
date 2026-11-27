Recorrido con lector de pantalla de las 8 pantallas (T33, #92), parte de la revisión de accesibilidad de la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3) (sección 6). Los hallazgos quedaron como issues pendientes: [#108 DEF-08](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/108), [#109 DEF-09](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/109), [#110 DEF-10](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/110) (severidad media) y [#111](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/111) (severidad baja).

Evidencia de la prueba de accesibilidad con lector de pantalla de las 8 pantallas de la app (HU01–HU08). Todo lo que aparece como "lo que dice TalkBack" es texto real tomado del log de TalkBack (no se inventó ninguna lectura) y se ve también en los videos y las capturas, donde TalkBack muestra su salida de voz en pantalla.

## Entorno

| | |
|---|---|
| Dispositivo | AVD `Medium_Phone_API_37.0` (Android 17, API 37, imagen Google Play), emulador sin ventana |
| TalkBack | `com.google.android.marvin.talkback` 17.0.0.889642762 (60201234) |
| Idioma del sistema / voz | Inglés (EE. UU.): los textos de TalkBack ("Button", "Double-tap to activate", "Heading", "Tab 1 of 3", "Error: Invalid input"…) salen en inglés; los textos de la app, en español |
| App | APK debug de `develop` con la ruta de arranque del Monkey (commit `65d0da8`), abierto con `--es start_route <ruta>` |
| Backend | BackVynils local en `http://localhost:3000` (no se apagó en ningún momento) |

## Método: cómo se obtuvo el texto hablado

1. En los ajustes de TalkBack (`com.android.talkback.TalkBackPreferencesActivity`) se activó **Display speech output** (la salida de voz se dibuja sobre la pantalla: se ve en las capturas y en los videos) y en *Advanced settings → Developer settings* se puso **Log output level = VERBOSE** (confirmando el aviso de privacidad). Se navegó esa interfaz con `uiautomator dump` + `input tap` por texto ([scripts/02_dev.sh](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/02_dev.sh), [scripts/03_verbose.sh](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/03_verbose.sh)).
2. Con VERBOSE, `logcat` muestra una línea por cada frase que TalkBack manda al motor de voz: `SpeechControllerImpl: Speaking fragment text="…"`. El script extrae esas líneas (`speech()` en [scripts/lib.sh](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/lib.sh)); cada fila de las tablas es lo que habló TalkBack entre un `logcat -c` y la lectura. No se oye el audio: se ve el texto exacto que recibe el motor de voz, así que cómo se **pronuncia** un símbolo o una hora (por ejemplo `•`, `+`, `5:05`) no está verificado.
3. **Cómo se mueve el foco.** El atajo de teclado `Alt+Derecha` de TalkBack **no sirve** en este emulador: `adb shell input` (tap, swipe, `keycombination`, `keyevent`) inyecta los eventos saltándose el filtro de accesibilidad, así que el explorador táctil y el interceptor de teclado de TalkBack no los reciben (un `input swipe` hacia la derecha cambió de pestaña en la app en vez de pasar al siguiente elemento; `Alt+Derecha` solo produjo lecturas dentro del diálogo de permiso de notificaciones de TalkBack (que toma el foco solo) y, en la app, no movió el foco más allá del primer elemento ni generó más habla; `keyevent TAB` mueve el foco de entrada, no recorre todo). También se probó `adb emu event send` (llega a otro dispositivo táctil virtual, no al de la pantalla principal) y `sendevent` (permiso denegado).
   Lo que sí funciona, y es lo que se usó: un ayudante propio de pruebas ([helper/Ax.java](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/helper/Ax.java), compilado a `helper/ax.jar` con `javac` + `d8`, ejecutado como `shell` con `app_process`) que usa **UiAutomation sin suprimir TalkBack** para ejecutar `ACTION_ACCESSIBILITY_FOCUS` sobre los nodos que TalkBack puede enfocar (`isScreenReaderFocusable`), ordenados de arriba abajo y de izquierda a derecha. TalkBack reacciona al evento de foco exactamente como si el usuario hubiera avanzado con "siguiente" y habla (y dibuja el recuadro verde de foco). La "exploración táctil" enfoca de la misma forma el elemento que está bajo un punto (el centro de elementos representativos), tras quitar el foco; el "doble toque" del envío de formularios es `ACTION_CLICK` sobre el elemento enfocado.
   Limitaciones: el orden es una aproximación del de TalkBack (aquí coincide con lo visual y con lo que TalkBack habló en cada paso, pero no se contrastó con un recorrido de gestos reales); no se probaron gestos de deslizamiento reales; las listas del backend de prueba caben en una pantalla, así que el desplazamiento automático al final de una lista larga no se ejercitó.
4. Video: `adb emu screenrecord` por segmentos de ≤150 s, convertido a mp4 con ffmpeg (`videos/HUxx.mp4`, `videos/mensajes_*.mp4`).
5. Errores de carga: modo avión solo en este emulador.

## Cómo leer las transcripciones

- **apertura (fila 0)**: lo que habló TalkBack al abrir la pantalla (incluye el nombre de la ventana "Vinilos", los mensajes "Cargando…" si alcanzan a verse y el primer foco automático). La **fila 1** es el reenfoque explícito del primer elemento: el elemento ya lo tenía (fila 0), por eso no hay habla nueva (`sin habla registrada`).
- `Double-tap to activate` (u otra pista) que aparece **al inicio de una fila** es la pista del elemento **anterior**: TalkBack la dice ~400 ms después del nombre y puede caer en el siguiente paso. No es un elemento nuevo.
- En las corridas de formularios aparecen avisos del teclado (`Showing English (US) (QWERTY)`, `keyboard hidden`, `normal keyboard`): son del IME, no de la app.
- Una fila vacía significa que no hubo habla en esa ventana de tiempo, no que no exista el elemento.

## Resumen

- **Alcance de elementos**: en las 8 pantallas todos los elementos interactivos (tarjetas, botones, FAB, pestañas, campos, desplegables) son alcanzables en la navegación lineal; no hay nodos clicables fuera de un elemento enfocable (revisado sobre el árbol completo en `logs/HUxx_arbol.txt`).
- **Etiquetas**: cada elemento interactivo tiene nombre y rol coherentes ("Crear álbum. Button", "Artistas. Tab. 2 of 3", "selected. Álbumes. Tab. 1 of 3"); los títulos son encabezados.
- **Mensajes temporales**: "Cargando…" y el error de carga se anuncian solos; los errores de validación de HU07 se anuncian con salto de foco al primer campo con error; en HU08 el error de duración inválida **no se anuncia** al enviar.
- Hallazgos concretos en la [tabla final](#tabla-de-hallazgos).

> **Nota (T45, [#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117)):** este recorrido es anterior a los ajustes que salieron del [Accessibility Scanner](./Accessibility-Scanner-%E2%80%94-Sprint-3). Desde T45, las tarjetas de Álbumes, Artistas y Coleccionistas también leen «Ver detalles» (sin el «›»); los títulos de las listas dicen «Catálogo de álbumes», «Lista de artistas» y «Lista de coleccionistas»; la sección de álbumes del detalle de artista se llama «Discografía», y el botón de HU08 dice «Guardar track» en lugar de «Asociar track». El comportamiento y el orden de recorrido no cambian, por eso no se repitió.

---

## HU01 · Catálogo de álbumes

Pantalla abierta con ruta: sin extra (pantalla inicial). Elementos enfocables: [logs/HU01_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU01_elementos.txt) · árbol completo: [logs/HU01_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU01_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/7c0159d2-dc9d-41b9-978d-af3c7dbeac6a | 1. **¿La descripción transmite el propósito?** Sí. Cada tarjeta se lee como "Portada de *X*. *X*. *Artista* · *año*. Button. In list" (nombre, artista, año y que se puede activar); el botón flotante dice "Crear álbum. Button"; las pestañas dicen su posición y estado ("selected. Álbumes. Tab. 1 of 3. In list. 3 items"). Reparo: la imagen de portada aporta "Portada de *X*" delante del nombre en cada tarjeta, así que el nombre se oye dos veces seguidas (ver hallazgos).<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: 11 paradas (encabezado, 6 tarjetas, botón "Crear álbum", 3 pestañas) en orden visual. Con 6 álbumes no hizo falta desplazar la lista.<br><br>3. **¿Se anuncian los mensajes temporales?** Sí: al abrir se anunció "Cargando álbumes…" (fila apertura). El error de carga se anuncia solo (ver sección de error de carga). |

<details>
<summary><b>Navegación lineal</b> (11 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Cargando álbumes… ¦ Vinilos ¦ Álbumes. Heading | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_01.png) |
| 2 | Portada de Buscando América. Buscando América. Rubén Blades Bellido de Luna · 1984. Button. In list | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_02.png) |
| 3 | Portada de Poeta del pueblo. Poeta del pueblo. Rubén Blades Bellido de Luna · 1984. Button | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_03.png) |
| 4 | Portada de A Night at the Opera. A Night at the Opera. Queen · 1975. Button | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_04.png) |
| 5 | Portada de A Day at the Races. A Day at the Races. Queen · 1976. Button | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_05.png) |
| 6 | Portada de Siembra. Siembra. Rubén Blades Bellido de Luna · 1978. Button | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_06.png) |
| 7 | Portada de Innuendo. Innuendo. Queen · 1991. Button | [lineal_07.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_07.png) |
| 8 | Crear álbum. Button. Out of list | [lineal_08.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_08.png) |
| 9 | selected. Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_09.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_09.png) |
| 10 | Artistas. Tab. 2 of 3 | [lineal_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_10.png) |
| 11 | Coleccionistas. Tab. 3 of 3 | [lineal_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/lineal_11.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | Álbumes | Álbumes. Heading | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/toque_1.png) |
| 2 | elemento sin texto | Portada de A Night at the Opera. A Night at the Opera. Queen · 1975. Button. In list | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/toque_2.png) |
| 3 | elemento sin texto | Crear álbum. Button. Out of list ¦ Double-tap to activate | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/toque_3.png) |
| 4 | elemento sin texto | Coleccionistas. Tab. 3 of 3. In list. 3 items | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU01/toque_4.png) |

</details>

---

## HU02 · Detalle del álbum

Pantalla abierta con `albums/100`. Elementos enfocables: [logs/HU02_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU02_elementos.txt) · árbol completo: [logs/HU02_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU02_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/3ea1af4f-8c44-434a-98c5-aba30564c16f | 1. **¿La descripción transmite el propósito?** En general sí: "Detalle del álbum. Heading", portada ("Portada de Buscando América. Image"), "Género: Salsa", "Sello discográfico: Elektra", "Ver artista: Rubén Blades Bellido de Luna. Button", "+ Asociar track. Button", comentarios con "Calificación: 5 de 5". Reparos: la lista de tracks se lee "1. Decisiones. 5:05" (la duración sale sin unidad; cómo la pronuncia el motor de voz no se verificó); el texto "• " del subtítulo y el "+" del botón llegan tal cual al motor de voz; el comentario de ejemplo del backend está en inglés ("The most relevant album of Ruben Blades").<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: "Volver", "Ver artista", "+ Asociar track" y las 3 pestañas se alcanzan (18 paradas). Los tracks y los comentarios son solo lectura.<br><br>3. **¿Se anuncian los mensajes temporales?** El estado de carga fue demasiado breve para quedar en el log de esta pantalla (apertura: "Vinilos ¦ Volver. Button"); el error de carga se anuncia (ver sección de error de carga). No se probó un envío correcto de comentarios/tracks para no escribir en el backend. |

<details>
<summary><b>Navegación lineal</b> (18 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Vinilos ¦ Volver. Button ¦ Double-tap to activate | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_01.png) |
| 2 | Detalle del álbum. Heading | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_02.png) |
| 3 | Portada de Buscando América. Image. In list | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_03.png) |
| 4 | Buscando América. Heading | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_04.png) |
| 5 | Rubén Blades Bellido de Luna • 1984 | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_05.png) |
| 6 | Género: Salsa | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_06.png) |
| 7 | Sello discográfico: Elektra | [lineal_07.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_07.png) |
| 8 | Ver artista: Rubén Blades Bellido de Luna. Button | [lineal_08.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_08.png) |
| 9 | Buscando América es el primer álbum de la banda de Rubén Blades y Seis del Solar lanzado en 1984. La producción, bajo el sello Elektra, fusiona diferentes ritmos musicales tales como la salsa, reggae, rock, y el jazz latino. El di… (completo en logs/) | [lineal_09.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_09.png) |
| 10 | Tracks. Heading | [lineal_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_10.png) |
| 11 | 1. Decisiones. 5:05 | [lineal_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_11.png) |
| 12 | 2. Desapariciones. 6:29 | [lineal_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_12.png) |
| 13 | + Asociar track. Button | [lineal_13.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_13.png) |
| 14 | Double-tap to activate ¦ Comentarios. Heading | [lineal_14.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_14.png) |
| 15 | Calificación: 5 de 5. The most relevant album of Ruben Blades | [lineal_15.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_15.png) |
| 16 | selected. Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_16.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_16.png) |
| 17 | Artistas. Tab. 2 of 3 | [lineal_17.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_17.png) |
| 18 | Coleccionistas. Tab. 3 of 3 | [lineal_18.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/lineal_18.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | elemento sin texto | Volver. Button ¦ Double-tap to activate | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/toque_1.png) |
| 2 | Sello discográfico: Elektra | Sello discográfico: Elektra. In list | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/toque_2.png) |
| 3 | elemento sin texto | 2. Desapariciones. 6:29 | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/toque_3.png) |
| 4 | elemento sin texto | Coleccionistas. Tab. 3 of 3. In list. 3 items | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU02/toque_4.png) |

</details>

---

## HU03 · Lista de artistas

Pantalla abierta con `artists_tab`. Elementos enfocables: [logs/HU03_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU03_elementos.txt) · árbol completo: [logs/HU03_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU03_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/a7fa949f-80b7-4a0b-9ca5-d5c52d167d0e | 1. **¿La descripción transmite el propósito?** Sí: "Imagen de Queen. Queen. Banda · 1970. Button. In list" da nombre, tipo, año y rol; mismo reparo de duplicación del nombre con la imagen.<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: 6 paradas (encabezado, 2 artistas, 3 pestañas). El backend de prueba solo tiene 2 artistas.<br><br>3. **¿Se anuncian los mensajes temporales?** El estado de carga no alcanzó a quedar en el log (apertura: "Vinilos ¦ Artistas. Heading"); el error de carga sí se anuncia (sección de error de carga). |

<details>
<summary><b>Navegación lineal</b> (6 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Vinilos ¦ Artistas. Heading | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_01.png) |
| 2 | Imagen de Queen. Queen. Banda · 1970. Button. In list | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_02.png) |
| 3 | Imagen de Rubén Blades Bellido de Luna. Rubén Blades Bellido de Luna. Músico · 1948. Button | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_03.png) |
| 4 | Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_04.png) |
| 5 | selected. Artistas. Tab. 2 of 3 | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_05.png) |
| 6 | Coleccionistas. Tab. 3 of 3 | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/lineal_06.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | Artistas | Artistas. Heading | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/toque_1.png) |
| 2 | elemento sin texto | Imagen de Rubén Blades Bellido de Luna. Rubén Blades Bellido de Luna. Músico · 1948. Button. In list | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/toque_2.png) |
| 3 | elemento sin texto | Álbumes. Tab. 1 of 3. In list. 3 items | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/toque_3.png) |
| 4 | elemento sin texto | Coleccionistas. Tab. 3 of 3 ¦ Double-tap to activate | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU03/toque_4.png) |

</details>

---

## HU04 · Detalle del artista

Pantalla abierta con `artists/BAND/101`. Elementos enfocables: [logs/HU04_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU04_elementos.txt) · árbol completo: [logs/HU04_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU04_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/5fb22d92-c35d-4e48-8f8c-3a485874fa9f | 1. **¿La descripción transmite el propósito?** Sí: "Detalle de artista. Heading", "Imagen de Queen. Image", "Queen. Heading", "Banda • Formada en 1970", biografía, "Álbumes. Heading" con tres botones ("A Night at the Opera. 1975. Button"), "Premios y reconocimientos. Heading" y "Premios lo Nuestro. Univisión · 1980". Los álbumes llevan la pista "Double-tap to ver detalles del álbum" (etiqueta de acción propia; mezcla la frase fija en inglés de TalkBack con el texto en español).<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: Volver, los 3 álbumes y las pestañas (15 paradas).<br><br>3. **¿Se anuncian los mensajes temporales?** Sí: se alcanzó a anunciar "Cargando artista…" al abrir (fila apertura). |

<details>
<summary><b>Navegación lineal</b> (15 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Vinilos ¦ Cargando artista… ¦ Volver. Button ¦ Double-tap to activate | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_01.png) |
| 2 | Detalle de artista. Heading | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_02.png) |
| 3 | Imagen de Queen. Image. In list | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_03.png) |
| 4 | Queen. Heading | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_04.png) |
| 5 | Banda • Formada en 1970 | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_05.png) |
| 6 | Queen es una banda británica de rock formada en 1970 en Londres por el cantante Freddie Mercury, el guitarrista Brian May, el baterista Roger Taylor y el bajista John Deacon. Si bien el grupo ha presentado bajas de dos de sus miem… (completo en logs/) | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_06.png) |
| 7 | Álbumes. Heading | [lineal_07.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_07.png) |
| 8 | A Night at the Opera. 1975. Button | [lineal_08.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_08.png) |
| 9 | A Day at the Races. 1976. Button | [lineal_09.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_09.png) |
| 10 | Innuendo. 1991. Button | [lineal_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_10.png) |
| 11 | Premios y reconocimientos. Heading | [lineal_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_11.png) |
| 12 | Premios lo Nuestro. Univisión · 1980 | [lineal_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_12.png) |
| 13 | Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_13.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_13.png) |
| 14 | selected. Artistas. Tab. 2 of 3 | [lineal_14.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_14.png) |
| 15 | Coleccionistas. Tab. 3 of 3 | [lineal_15.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/lineal_15.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | elemento sin texto | Double-tap to activate | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/toque_1.png) |
| 2 | Queen es una banda británica de rock formada en 1970 en Londres por e… (completo en logs/) | Queen es una banda británica de rock formada en 1970 en Londres por el cantante Freddie Mercury, el guitarrista Brian May, el baterista Roger Taylor y el bajista John Deacon. Si bien el grupo ha presentado bajas de dos de sus miem… (completo en logs/) | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/toque_2.png) |
| 3 | elemento sin texto | Innuendo. 1991. Button ¦ Double-tap to ver detalles del álbum | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/toque_3.png) |
| 4 | elemento sin texto | Coleccionistas. Tab. 3 of 3. In list. 3 items | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU04/toque_4.png) |

</details>

---

## HU05 · Lista de coleccionistas

Pantalla abierta con `collectors_tab`. Elementos enfocables: [logs/HU05_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU05_elementos.txt) · árbol completo: [logs/HU05_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU05_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/78889a29-ac53-45e1-b2d4-142f743c1d15 | 1. **¿La descripción transmite el propósito?** Sí: "Manolo Bellon. 1 álbum. Button. In list"; encabezado "Coleccionistas. Heading".<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: 6 paradas (encabezado, 2 coleccionistas, 3 pestañas).<br><br>3. **¿Se anuncian los mensajes temporales?** No se observó ninguno en la pantalla (la carga fue instantánea); el error de carga de listas se probó en HU01/HU03 con el mismo componente. |

<details>
<summary><b>Navegación lineal</b> (6 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Double-tap to activate ¦ Vinilos ¦ Coleccionistas. Heading | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_01.png) |
| 2 | Manolo Bellon. 1 álbum. Button. In list | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_02.png) |
| 3 | Jaime Monsalve. 1 álbum. Button | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_03.png) |
| 4 | Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_04.png) |
| 5 | Artistas. Tab. 2 of 3 | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_05.png) |
| 6 | selected. Coleccionistas. Tab. 3 of 3 | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/lineal_06.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | Coleccionistas | Coleccionistas. Heading | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/toque_1.png) |
| 2 | elemento sin texto | Jaime Monsalve. 1 álbum. Button. In list | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/toque_2.png) |
| 3 | elemento sin texto | Álbumes. Tab. 1 of 3. In list. 3 items | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/toque_3.png) |
| 4 | elemento sin texto | selected. Coleccionistas. Tab. 3 of 3 | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU05/toque_4.png) |

</details>

---

## HU06 · Detalle del coleccionista

Pantalla abierta con `collectors/100`. Elementos enfocables: [logs/HU06_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU06_elementos.txt) · árbol completo: [logs/HU06_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU06_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/9366c475-bab9-4145-ae6b-f6d87d944514 | 1. **¿La descripción transmite el propósito?** Sí: encabezados "Detalle del coleccionista", "Gustos", "Mi colección"; datos "Teléfono: 3502457896", "Correo: manollo@caracol.com.co"; elementos activables ("Rubén Blades Bellido de Luna. Button", "Buscando América. Button" con la pista "Double-tap to ver detalles del álbum"). Reparo: el botón de "Gustos" solo dice el nombre del artista y no deja claro a dónde lleva (se oye "Double-tap to activate").<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: Volver, el gusto, el álbum de la colección y las 3 pestañas (12 paradas).<br><br>3. **¿Se anuncian los mensajes temporales?** No se observó ninguno (carga instantánea); el error de carga de detalle se probó en HU02. |

<details>
<summary><b>Navegación lineal</b> (12 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Vinilos ¦ Volver. Button | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_01.png) |
| 2 | Detalle del coleccionista. Heading | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_02.png) |
| 3 | Manolo Bellon. Heading. In list | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_03.png) |
| 4 | Teléfono: 3502457896 | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_04.png) |
| 5 | Correo: manollo@caracol.com.co | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_05.png) |
| 6 | Gustos. Heading | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_06.png) |
| 7 | Rubén Blades Bellido de Luna. Button | [lineal_07.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_07.png) |
| 8 | Mi colección. Heading | [lineal_08.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_08.png) |
| 9 | Buscando América. Button | [lineal_09.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_09.png) |
| 10 | Double-tap to ver detalles del álbum ¦ Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_10.png) |
| 11 | Artistas. Tab. 2 of 3 | [lineal_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_11.png) |
| 12 | selected. Coleccionistas. Tab. 3 of 3 | [lineal_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/lineal_12.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | elemento sin texto | Double-tap to activate | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/toque_1.png) |
| 2 | Correo: manollo@caracol.com.co | Correo: manollo@caracol.com.co. In list | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/toque_2.png) |
| 3 | Mi colección | Mi colección. Heading | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/toque_3.png) |
| 4 | elemento sin texto | selected. Coleccionistas. Tab. 3 of 3. In list. 3 items | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU06/toque_4.png) |

</details>

---

## HU07 · Crear álbum

Pantalla abierta con `create_album`. Elementos enfocables: [logs/HU07_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU07_elementos.txt) · árbol completo: [logs/HU07_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU07_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/e6decf4e-1ec5-448e-98f3-850283b539e8 | 1. **¿La descripción transmite el propósito?** En su mayoría sí ("Edit box. Nombre", "Guardar álbum. Button", "Información del álbum. Heading"). Reparos: los tres selectores (Artista, Género, Sello discográfico) se anuncian como "Edit box … Drop down list" (son `EditText` de solo selección: el rol "Edit box" confunde); al leer "Fecha de lanzamiento" no se dice el formato (el `DD/MM/AAAA` solo se oye al editar: "Editing. Edit box. Fecha de lanzamiento. DD/MM/AAAA"); ningún campo se anuncia como obligatorio.<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: Volver, los 7 campos, "Guardar álbum" y las pestañas (14 paradas), en orden de arriba abajo.<br><br>3. **¿Se anuncian los mensajes temporales?** Parcialmente. Al enviar vacío TalkBack dijo (en menos de ~4 s) "Error: Invalid input … Editing. Edit box. Nombre. Ingresa el nombre del álbum.": la app mueve el foco al primer campo con error y lo lee; los otros 6 errores (artista, género, sello, fecha, portada, descripción) no se anuncian y solo se descubren recorriendo los campos, donde cada uno se lee como "Error: Invalid input. Edit box. *Campo*. *Mensaje*" (en el campo Fecha vacío la lectura registrada no incluyó el mensaje, solo "Error: Invalid input. Edit box. Fecha de lanzamiento"; en esa captura el campo queda tapado por el teclado y no se pudo confirmar la causa). Con datos inválidos (fecha escrita como `2099-01-01`, portada `abc`) pasó lo mismo: anunció el primer error (Artista) y al recorrer lee "Ingresa una fecha válida (DD/MM/AAAA)." y "Ingresa una URL válida." (la fecha se rechazó por formato, no por ser futura). El prefijo "Error: Invalid input" es el texto genérico de Compose según el idioma del sistema (aquí inglés), no un mensaje de la app. No se probó el envío correcto ("Guardando…") para no escribir en el backend. |

<details>
<summary><b>Navegación lineal</b> (14 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Vinilos ¦ Volver. Button ¦ Double-tap to activate | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_01.png) |
| 2 | Crear álbum. Heading | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_02.png) |
| 3 | Información del álbum. Heading | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_03.png) |
| 4 | Edit box. Nombre | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_04.png) |
| 5 | Double-tap to edit text. Double-tap and hold to long press. Actions available, use Tap with 3 fingers to view ¦ Edit box. Artista. Drop down list | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_05.png) |
| 6 | Edit box. Género. Drop down list | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_06.png) |
| 7 | Edit box. Sello discográfico. Drop down list | [lineal_07.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_07.png) |
| 8 | Edit box. Fecha de lanzamiento | [lineal_08.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_08.png) |
| 9 | Edit box. URL de la portada | [lineal_09.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_09.png) |
| 10 | Edit box. Descripción | [lineal_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_10.png) |
| 11 | Guardar álbum. Button | [lineal_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_11.png) |
| 12 | Double-tap to activate ¦ selected. Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_12.png) |
| 13 | Artistas. Tab. 2 of 3 | [lineal_13.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_13.png) |
| 14 | Coleccionistas. Tab. 3 of 3 | [lineal_14.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/lineal_14.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | elemento sin texto | Volver. Button ¦ Double-tap to activate | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/toque_1.png) |
| 2 | (sin texto) android.widget.EditText | Edit box. Artista. Drop down list | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/toque_2.png) |
| 3 | (sin texto) android.widget.EditText | Edit box. Descripción ¦ Double-tap to edit text. Double-tap and hold to long press. Actions available, use Tap with 3 fingers to view | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/toque_3.png) |
| 4 | elemento sin texto | Coleccionistas. Tab. 3 of 3. In list. 3 items | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU07/toque_4.png) |

</details>

<details>
<summary><b>Mensajes temporales (validación)</b>: lo que dijo TalkBack, paso a paso</summary>

Video: [videos/mensajes_hu07.mp4](https://github.com/user-attachments/assets/a8674033-d7c3-4ae2-bea2-0427157d5618) · datos crudos: [logs/mensajes_hu07.tsv](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/mensajes_hu07.tsv). Se hacen dos pruebas: enviar el formulario vacío y enviarlo con datos inválidos; después se recorre la pantalla con "siguiente" para ver cómo se leen los errores.

| mensajes_hu07.mp4 |
|---|
| https://github.com/user-attachments/assets/a8674033-d7c3-4ae2-bea2-0427157d5618 |


| # | Momento | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | apertura | Double-tap to activate ¦ Vinilos ¦ Volver. Button ¦ Double-tap to activate | [01_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/01_apertura.png) |
| 2 | foco_en_enviar | Double-tap to edit text. Double-tap and hold to long press. Actions available, use Tap with 3 fingers to view ¦ Guardar álbum. Button | [02_foco_en_enviar.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/02_foco_en_enviar.png) |
| 3 | enviar_vacio_0s | _(sin habla registrada)_ | [03_enviar_vacio_0s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/03_enviar_vacio_0s.png) |
| 4 | enviar_vacio_3s | Error: Invalid input ¦ Error: Invalid input. Editing. Edit box. Nombre. Ingresa el nombre del álbum. | [04_enviar_vacio_3s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/04_enviar_vacio_3s.png) |
| 5 | lectura_1 | normal keyboard | [05_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/05_lectura_1.png) |
| 6 | lectura_2 | Showing English (US) (QWERTY) | [06_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/06_lectura_2.png) |
| 7 | lectura_3 | Crear álbum. Heading ¦ Información del álbum. Heading | [07_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/07_lectura_3.png) |
| 8 | lectura_4 | Error: Invalid input. Editing. Edit box. Nombre. Ingresa el nombre del álbum. | [08_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/08_lectura_4.png) |
| 9 | lectura_5 | Error: Invalid input. Edit box. Artista. Selecciona un artista.. Drop down list | [09_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/09_lectura_5.png) |
| 10 | lectura_6 | Error: Invalid input. Edit box. Género. Selecciona un género.. Drop down list | [10_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/10_lectura_6.png) |
| 11 | lectura_7 | Error: Invalid input. Edit box. Sello discográfico. Selecciona un sello discográfico.. Drop down list | [11_lectura_7.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/11_lectura_7.png) |
| 12 | lectura_8 | Error: Invalid input. Edit box. Fecha de lanzamiento | [12_lectura_8.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/12_lectura_8.png) |
| 13 | lectura_9 | Error: Invalid input. Edit box. URL de la portada. Ingresa la URL de la portada. | [13_lectura_9.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/13_lectura_9.png) |
| 14 | lectura_10 | Error: Invalid input. Edit box. Descripción. Ingresa una descripción. | [14_lectura_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/14_lectura_10.png) |
| 15 | lectura_11 | Guardar álbum. Button ¦ Double-tap to activate | [15_lectura_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/15_lectura_11.png) |
| 16 | apertura2 | Home ¦ keyboard hidden ¦ Vinilos ¦ Volver. Button ¦ Double-tap to activate | [16_apertura2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/16_apertura2.png) |
| 17 | tras_escribir_nombre | Showing English (US) (QWERTY) | [17_tras_escribir_nombre.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/17_tras_escribir_nombre.png) |
| 18 | tras_escribir_fecha_futura | Editing. Edit box. Fecha de lanzamiento. DD/MM/AAAA ¦ Showing English (US) (QWERTY) | [18_tras_escribir_fecha_futura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/18_tras_escribir_fecha_futura.png) |
| 19 | tras_escribir_portada_invalida | keyboard hidden | [19_tras_escribir_portada_invalida.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/19_tras_escribir_portada_invalida.png) |
| 20 | foco_en_enviar2 | Guardar álbum. Button ¦ Double-tap to activate | [20_foco_en_enviar2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/20_foco_en_enviar2.png) |
| 21 | enviar_invalido_0s | Error: Invalid input ¦ Error: Invalid input. Editing. Edit box. Artista. Selecciona un artista.. Drop down list | [21_enviar_invalido_0s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/21_enviar_invalido_0s.png) |
| 22 | enviar_invalido_3s | Error: Invalid input ¦ Error: Invalid input. Editing. Edit box. Artista. Selecciona un artista.. Drop down list | [22_enviar_invalido_3s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/22_enviar_invalido_3s.png) |
| 23 | lectura_1 | Volver. Button ¦ Double-tap to activate | [23_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/23_lectura_1.png) |
| 24 | lectura_2 | Crear álbum. Heading | [24_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/24_lectura_2.png) |
| 25 | lectura_3 | Información del álbum. Heading | [25_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/25_lectura_3.png) |
| 26 | lectura_4 | A. Edit box. Nombre | [26_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/26_lectura_4.png) |
| 27 | lectura_5 | Double-tap to edit text. Double-tap and hold to long press. Actions available, use Tap with 3 fingers to view ¦ Error: Invalid input. Editing. Edit box. Artista. Selecciona un artista.. Drop down list | [27_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/27_lectura_5.png) |
| 28 | lectura_6 | Error: Invalid input. Edit box. Género. Selecciona un género.. Drop down list | [28_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/28_lectura_6.png) |
| 29 | lectura_7 | Error: Invalid input. Edit box. Sello discográfico. Selecciona un sello discográfico.. Drop down list | [29_lectura_7.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/29_lectura_7.png) |
| 30 | lectura_8 | Error: Invalid input. 2099-01-01. Edit box. Fecha de lanzamiento. Ingresa una fecha válida (DD/MM/AAAA). | [30_lectura_8.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/30_lectura_8.png) |
| 31 | lectura_9 | Error: Invalid input. abc. Edit box. URL de la portada. Ingresa una URL válida. | [31_lectura_9.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/31_lectura_9.png) |
| 32 | lectura_10 | Error: Invalid input. Edit box. Descripción. Ingresa una descripción. | [32_lectura_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/32_lectura_10.png) |
| 33 | lectura_11 | selected. Álbumes. Tab. 1 of 3. In list. 3 items | [33_lectura_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/33_lectura_11.png) |
| 34 | lectura_12 | Artistas. Tab. 2 of 3 | [34_lectura_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/34_lectura_12.png) |
| 35 | lectura_13 | Coleccionistas. Tab. 3 of 3 | [35_lectura_13.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu07/35_lectura_13.png) |

</details>

---

## HU08 · Asociar track a un álbum

Pantalla abierta con `albums/100/tracks/new`. Elementos enfocables: [logs/HU08_elementos.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU08_elementos.txt) · árbol completo: [logs/HU08_arbol.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/HU08_arbol.txt)

| Video del recorrido | Respuestas al codelab |
|---|---|
| https://github.com/user-attachments/assets/0c0f53b0-9f62-47d1-9127-0cb2933a0fce | 1. **¿La descripción transmite el propósito?** Sí: "Asociar track. Heading", "Álbum seleccionado: Buscando América. Heading", "Edit box. Nombre del track", "Edit box. Duración", "Tracks existentes. Heading", "Asociar track. Button". Reparo: "Duración" no dice el formato esperado (el error posterior sí: "(mm:ss)").<br><br>2. **¿Se llega a todos los elementos interactivos?** Sí: Volver, los 2 campos, el botón y las pestañas (12 paradas); los tracks existentes son solo lectura.<br><br>3. **¿Se anuncian los mensajes temporales?** Solo a medias. Enviar **vacío**: se anuncia (salto de foco: "Error: Invalid input … Edit box. Nombre del track. Ingresa el nombre del track."), pero el error de duración vacía solo aparece al recorrer ("Error: Invalid input. Edit box. Duración. Ingresa la duración."). Enviar con **duración inválida** (`abc`): **no se anuncia nada** (filas 18–19 sin habla; la captura `19_enviar_invalido_3s.png` muestra el error en rojo "Ingresa una duración válida (mm:ss)."): el foco de TalkBack se queda en el botón y el usuario no sabe que falló; el mensaje solo se oye si recorre de nuevo hasta el campo. (Nota de la prueba: `input text` truncó "Track de prueba" a "Track" por el espacio; no cambia el resultado.) |

<details>
<summary><b>Navegación lineal</b> (12 paradas): lo que dijo TalkBack, paso a paso</summary>

| # | Lo que dice TalkBack | Captura |
|---|---|---|
| apertura | Cargando álbum… ¦ Vinilos ¦ Volver. Button ¦ Double-tap to activate | [lineal_00_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_00_apertura.png) |
| 1 | _(sin habla registrada)_ | [lineal_01.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_01.png) |
| 2 | Asociar track. Heading | [lineal_02.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_02.png) |
| 3 | Álbum seleccionado: Buscando América. Heading | [lineal_03.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_03.png) |
| 4 | Edit box. Nombre del track | [lineal_04.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_04.png) |
| 5 | Edit box. Duración | [lineal_05.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_05.png) |
| 6 | Double-tap to edit text. Double-tap and hold to long press. Actions available, use Tap with 3 fingers to view ¦ Tracks existentes. Heading | [lineal_06.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_06.png) |
| 7 | Decisiones. 5:05 | [lineal_07.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_07.png) |
| 8 | Desapariciones. 6:29 | [lineal_08.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_08.png) |
| 9 | Asociar track. Button | [lineal_09.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_09.png) |
| 10 | Double-tap to activate ¦ selected. Álbumes. Tab. 1 of 3. In list. 3 items | [lineal_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_10.png) |
| 11 | Artistas. Tab. 2 of 3 | [lineal_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_11.png) |
| 12 | Coleccionistas. Tab. 3 of 3 | [lineal_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/lineal_12.png) |
| | _(fin: no hay más elementos)_ | |

</details>

<details>
<summary><b>Exploración táctil</b> (4 toques): lo que dijo TalkBack, paso a paso</summary>

| # | Toque en | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | elemento sin texto | Double-tap to activate | [toque_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/toque_1.png) |
| 2 | (sin texto) android.widget.EditText | Edit box. Duración ¦ Double-tap to edit text. Double-tap and hold to long press. Actions available, use Tap with 3 fingers to view | [toque_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/toque_2.png) |
| 3 | elemento sin texto | Desapariciones. 6:29 | [toque_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/toque_3.png) |
| 4 | elemento sin texto | Coleccionistas. Tab. 3 of 3. In list. 3 items | [toque_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/HU08/toque_4.png) |

</details>

<details>
<summary><b>Mensajes temporales (validación)</b>: lo que dijo TalkBack, paso a paso</summary>

Video: [videos/mensajes_hu08.mp4](https://github.com/user-attachments/assets/d0171e4d-1077-487b-9b4e-5c7875500ea7) · datos crudos: [logs/mensajes_hu08.tsv](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/mensajes_hu08.tsv). Se hacen dos pruebas: enviar el formulario vacío y enviarlo con datos inválidos; después se recorre la pantalla con "siguiente" para ver cómo se leen los errores.

| mensajes_hu08.mp4 |
|---|
| https://github.com/user-attachments/assets/d0171e4d-1077-487b-9b4e-5c7875500ea7 |


| # | Momento | Lo que dice TalkBack | Captura |
|---|---|---|---|
| 1 | apertura | Vinilos ¦ Volver. Button ¦ Double-tap to activate | [01_apertura.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/01_apertura.png) |
| 2 | foco_en_enviar | Asociar track. Button ¦ Double-tap to activate | [02_foco_en_enviar.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/02_foco_en_enviar.png) |
| 3 | enviar_vacio_0s | Error: Invalid input | [03_enviar_vacio_0s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/03_enviar_vacio_0s.png) |
| 4 | enviar_vacio_3s | Error: Invalid input ¦ Error: Invalid input. Editing. Edit box. Nombre del track. Ingresa el nombre del track. | [04_enviar_vacio_3s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/04_enviar_vacio_3s.png) |
| 5 | lectura_1 | Showing English (US) (QWERTY) | [05_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/05_lectura_1.png) |
| 6 | lectura_2 | _(sin habla registrada)_ | [06_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/06_lectura_2.png) |
| 7 | lectura_3 | Álbum seleccionado: Buscando América. Heading | [07_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/07_lectura_3.png) |
| 8 | lectura_4 | Error: Invalid input. Editing. Edit box. Nombre del track. Ingresa el nombre del track. | [08_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/08_lectura_4.png) |
| 9 | lectura_5 | Error: Invalid input. Edit box. Duración. Ingresa la duración. | [09_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/09_lectura_5.png) |
| 10 | lectura_6 | Tracks existentes. Heading | [10_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/10_lectura_6.png) |
| 11 | lectura_7 | Decisiones. 5:05 | [11_lectura_7.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/11_lectura_7.png) |
| 12 | lectura_8 | Desapariciones. 6:29 | [12_lectura_8.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/12_lectura_8.png) |
| 13 | lectura_9 | Asociar track. Button ¦ Double-tap to activate | [13_lectura_9.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/13_lectura_9.png) |
| 14 | apertura2 | keyboard hidden ¦ Cargando álbum… ¦ Vinilos ¦ Volver. Button ¦ Double-tap to activate | [14_apertura2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/14_apertura2.png) |
| 15 | tras_escribir_nombre | Showing English (US) (QWERTY) | [15_tras_escribir_nombre.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/15_tras_escribir_nombre.png) |
| 16 | tras_escribir_duracion_invalida | Showing English (US) (QWERTY) ¦ abc | [16_tras_escribir_duracion_invalida.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/16_tras_escribir_duracion_invalida.png) |
| 17 | foco_en_enviar2 | Asociar track. Button ¦ Double-tap to activate | [17_foco_en_enviar2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/17_foco_en_enviar2.png) |
| 18 | enviar_invalido_0s | _(sin habla registrada)_ | [18_enviar_invalido_0s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/18_enviar_invalido_0s.png) |
| 19 | enviar_invalido_3s | _(sin habla registrada)_ | [19_enviar_invalido_3s.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/19_enviar_invalido_3s.png) |
| 20 | lectura_1 | Volver. Button ¦ Double-tap to activate | [20_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/20_lectura_1.png) |
| 21 | lectura_2 | Asociar track. Heading | [21_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/21_lectura_2.png) |
| 22 | lectura_3 | Álbum seleccionado: Buscando América. Heading | [22_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/22_lectura_3.png) |
| 23 | lectura_4 | Track. Edit box. Nombre del track | [23_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/23_lectura_4.png) |
| 24 | lectura_5 | Error: Invalid input. Editing. abc. Edit box. Duración. Ingresa una duración válida (mm:ss). | [24_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/24_lectura_5.png) |
| 25 | lectura_6 | Tracks existentes. Heading | [25_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/25_lectura_6.png) |
| 26 | lectura_7 | Decisiones. 5:05 | [26_lectura_7.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/26_lectura_7.png) |
| 27 | lectura_8 | Desapariciones. 6:29 | [27_lectura_8.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/27_lectura_8.png) |
| 28 | lectura_9 | Asociar track. Button ¦ Double-tap to activate | [28_lectura_9.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/28_lectura_9.png) |
| 29 | lectura_10 | selected. Álbumes. Tab. 1 of 3. In list. 3 items | [29_lectura_10.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/29_lectura_10.png) |
| 30 | lectura_11 | Artistas. Tab. 2 of 3 | [30_lectura_11.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/30_lectura_11.png) |
| 31 | lectura_12 | Double-tap to activate ¦ Coleccionistas. Tab. 3 of 3 | [31_lectura_12.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_hu08/31_lectura_12.png) |

</details>

---

## Estado de error de carga (aplica a HU01, HU03 y HU02)

Se activa el modo avión solo en el emulador (`adb shell cmd connectivity airplane-mode enable`, y `disable` al final; el backend local no se tocó). Video: [videos/mensajes_carga.mp4](https://github.com/user-attachments/assets/cda7b0b6-719b-4fc0-bbda-408df4a20a0f) · datos crudos: [logs/mensajes_carga.tsv](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/logs/mensajes_carga.tsv).

| mensajes_carga.mp4 |
|---|
| https://github.com/user-attachments/assets/cda7b0b6-719b-4fc0-bbda-408df4a20a0f |


| # | Momento | Lo que dice TalkBack | Captura |
|---|---|---|---|
| | _airplane_mode=1_ | | |
| 1 | lista_albumes_error | Vinilos ¦ No pudimos conectarnos con el servidor. Revisa tu conexión.. Reintentar. Button ¦ Álbumes. Heading | [01_lista_albumes_error.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/01_lista_albumes_error.png) |
| 2 | lectura_1 | _(sin habla registrada)_ | [02_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/02_lectura_1.png) |
| 3 | lectura_2 | No pudimos conectarnos con el servidor. Revisa tu conexión. | [03_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/03_lectura_2.png) |
| 4 | lectura_3 | Reintentar. Button ¦ Double-tap to activate | [04_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/04_lectura_3.png) |
| 5 | lectura_4 | Crear álbum. Button ¦ Double-tap to activate | [05_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/05_lectura_4.png) |
| 6 | lectura_5 | selected. Álbumes. Tab. 1 of 3. In list. 3 items | [06_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/06_lectura_5.png) |
| 7 | lectura_6 | Artistas. Tab. 2 of 3 | [07_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/07_lectura_6.png) |
| 8 | lectura_7 | Double-tap to activate ¦ Coleccionistas. Tab. 3 of 3 | [08_lectura_7.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/08_lectura_7.png) |
| 9 | lista_artistas_error | Double-tap to activate ¦ Vinilos ¦ No pudimos conectarnos con el servidor. Revisa tu conexión.. Reintentar. Button ¦ Artistas. Heading. Out of list | [09_lista_artistas_error.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/09_lista_artistas_error.png) |
| 10 | lectura_1 | _(sin habla registrada)_ | [10_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/10_lectura_1.png) |
| 11 | lectura_2 | No pudimos conectarnos con el servidor. Revisa tu conexión. | [11_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/11_lectura_2.png) |
| 12 | lectura_3 | Reintentar. Button ¦ Double-tap to activate | [12_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/12_lectura_3.png) |
| 13 | lectura_4 | Álbumes. Tab. 1 of 3. In list. 3 items | [13_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/13_lectura_4.png) |
| 14 | lectura_5 | selected. Artistas. Tab. 2 of 3 | [14_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/14_lectura_5.png) |
| 15 | lectura_6 | Coleccionistas. Tab. 3 of 3 | [15_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/15_lectura_6.png) |
| 16 | detalle_album_error | Vinilos ¦ No pudimos conectarnos con el servidor. Revisa tu conexión.. Reintentar. Button ¦ Volver. Button. Out of list | [16_detalle_album_error.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/16_detalle_album_error.png) |
| 17 | lectura_1 | _(sin habla registrada)_ | [17_lectura_1.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/17_lectura_1.png) |
| 18 | lectura_2 | Detalle del álbum. Heading | [18_lectura_2.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/18_lectura_2.png) |
| 19 | lectura_3 | No pudimos conectarnos con el servidor. Revisa tu conexión. | [19_lectura_3.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/19_lectura_3.png) |
| 20 | lectura_4 | Reintentar. Button ¦ Double-tap to activate | [20_lectura_4.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/20_lectura_4.png) |
| 21 | lectura_5 | selected. Álbumes. Tab. 1 of 3. In list. 3 items | [21_lectura_5.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/21_lectura_5.png) |
| 22 | lectura_6 | Artistas. Tab. 2 of 3 | [22_lectura_6.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/22_lectura_6.png) |
| 23 | lectura_7 | Double-tap to activate ¦ Coleccionistas. Tab. 3 of 3 | [23_lectura_7.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/23_lectura_7.png) |
| | _airplane_mode=0_ | | |
| 24 | lista_albumes_con_red | Cargando álbumes… ¦ Vinilos ¦ Álbumes. Heading. Out of list | [24_lista_albumes_con_red.png](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/capturas/mensajes_carga/24_lista_albumes_con_red.png) |

**Lectura.** En las tres pantallas probadas (lista de álbumes, lista de artistas y detalle de álbum) el error se anuncia solo al aparecer: "No pudimos conectarnos con el servidor. Revisa tu conexión.. Reintentar. Button" (filas 1, 9 y 16), y al recorrer se llega al mensaje y luego a "Reintentar. Button" (filas 4, 12 y 20), antes del botón "Crear álbum" y las pestañas. Después de quitar el modo avión y reabrir, la lista vuelve a anunciar "Cargando álbumes…" (fila 24). Reparo menor: el doble punto en "conexión.. Reintentar" (el texto termina en punto y TalkBack agrega su separador). Las filas `lectura_1` vacías son el reenfoque del primer elemento ya enfocado.


---

## Tabla de hallazgos

Severidad: **Alta** = el usuario de TalkBack se queda sin información necesaria o bloqueado; **Media** = confunde o exige adivinar; **Baja** = verbosidad/pulido. Los hallazgos de pronunciación no se pudieron verificar con audio.

| Pantalla | Hallazgo | Evidencia | Severidad |
|---|---|---|---|
| HU08 | Al enviar con una duración inválida TalkBack **no anuncia nada**: el foco queda en el botón y el error solo se oye si se recorre hasta el campo | `logs/mensajes_hu08.tsv` filas 18–19 sin habla; fila 24 lo lee al recorrer; captura `capturas/mensajes_hu08/19_enviar_invalido_3s.png` | Media |
| HU07 / HU08 | Solo se anuncia el **primer** error de validación (salto de foco); los demás se descubren recorriendo campo por campo, y no se dice cuántos hay | `logs/mensajes_hu07.tsv` filas 4 y 8–14 (6 errores más); `mensajes_hu08.tsv` filas 4, 8–9 | Media |
| HU07 | Los selectores Artista, Género y Sello se anuncian como "**Edit box** … Drop down list" (rol de campo de texto en un elemento de solo selección) | HU07 lineal filas 5–7; árbol `logs/HU07_arbol.txt` (`android.widget.EditText`) | Media |
| HU07 | "Fecha de lanzamiento" no dice el formato al leerla (solo al editar); con `2099-01-01` el error exige `DD/MM/AAAA`, formato que no se avisó al leer el campo | HU07 lineal fila 8 vs `mensajes_hu07.tsv` fila 18 ("DD/MM/AAAA") y fila 30 | Baja |
| HU07 / HU08 | Ningún campo se anuncia como obligatorio ni con su formato (Duración: "(mm:ss)" solo aparece en el error) | HU07 lineal filas 4–10; HU08 lineal fila 5 | Baja |
| HU07 / HU08 | Los errores se leen con el prefijo genérico "**Error: Invalid input**" (texto por defecto de Compose, en el idioma del sistema), repetido en cada campo, antes del mensaje específico | `mensajes_hu07.tsv` filas 4, 8–14; `mensajes_hu08.tsv` filas 4, 8–9 | Baja |
| HU01 / HU03 | La imagen de la tarjeta se lee antes del nombre y lo repite: "Portada de Siembra. Siembra. Rubén Blades Bellido de Luna · 1978. Button"; "Imagen de Queen. Queen. Banda · 1970. Button" | HU01 lineal filas 2–7; HU03 lineal filas 2–3 | Baja |
| HU01–HU04 | Símbolos que llegan tal cual al motor de voz: "·" (tarjetas), "•" ("Rubén Blades Bellido de Luna • 1984", "Banda • Formada en 1970") y "+" ("+ Asociar track. Button"); su pronunciación depende del motor de voz (no verificada) | HU02 lineal filas 5 y 13; HU04 lineal fila 5; HU01 lineal fila 2 | Baja |
| HU02 / HU08 | Duración de tracks sin unidad: "1. Decisiones. 5:05", "Decisiones. 5:05" | HU02 lineal fila 11; HU08 lineal fila 7 | Baja |
| HU04 / HU06 | Pista de acción propia mezcla la frase fija de TalkBack con español: "Double-tap to ver detalles del álbum"; el botón de "Gustos" (HU06) solo dice el nombre del artista, sin destino | HU04 toque 3; HU06 lineal filas 7 y 10 | Baja |
| HU02 | Dato de prueba del backend en inglés dentro de una app en español: "Calificación: 5 de 5. The most relevant album of Ruben Blades" | HU02 lineal fila 15 | Baja (dato, no código) |
| Error de carga (HU01, HU02, HU03) | Mensaje con doble punto al leerse: "…Revisa tu conexión.. Reintentar. Button" | `logs/mensajes_carga.tsv` filas 1, 9, 16 | Baja |

Lo que está bien (con evidencia): encabezados en todas las pantallas (`… Heading`); pestañas con estado y posición ("selected. Álbumes. Tab. 1 of 3. In list. 3 items"); botón flotante con etiqueta ("Crear álbum. Button"); botón "Volver" siempre primero en los detalles; estados "Cargando…" y error de carga con "Reintentar" anunciados solos y alcanzables; ningún elemento interactivo sin etiqueta ni inalcanzable en las 8 pantallas.


---

## Cómo reproducir

Requisitos: emulador `Medium_Phone_API_37.0` (Android 17, imagen Google Play) encendido, APK debug instalado, backend local en `http://localhost:3000`, Android SDK (`javac` y `d8`) y los archivos de la carpeta `pruebas/sprint-3/talkback/` de esta wiki (por ejemplo, clonando el repositorio de la wiki).

```
cd pruebas/sprint-3/talkback
adb devices                                  # anota el serial del emulador
export ANDROID_SERIAL=emulator-5554          # el serial de arriba
export OUT=$PWD/salida                       # carpeta para capturas, logs y videos
bash scripts/03_verbose.sh                   # Display speech output + log VERBOSE (una vez; persiste)

AJ=$ANDROID_HOME/platforms/android-37.0/android.jar    # compila helper/ax.jar
mkdir -p helper/out && javac -cp $AJ --release 11 -d helper/out helper/Ax.java
$ANDROID_HOME/build-tools/36.0.0/d8 --lib $AJ --output helper/ax.jar helper/out/*.class

bash scripts/hu.sh HU02 albums/100           # una pantalla: video, lineal y táctil
bash scripts/todas.sh                        # HU01..HU08
bash scripts/mensajes.sh hu07                # hu07 | hu08 | carga
```

| Script | Para qué |
|---|---|
| [`scripts/lib.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/lib.sh) | toque por texto, TalkBack on/off, `speech()`, wrapper `ax` |
| [`scripts/lib_rec.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/lib_rec.sh) | grabación por segmentos y conversión a mp4 |
| [`scripts/02_dev.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/02_dev.sh), [`scripts/03_verbose.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/03_verbose.sh) | navegación de los ajustes de TalkBack (Display speech output, VERBOSE) |
| [`scripts/hu.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/hu.sh), [`scripts/todas.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/todas.sh) | recorrido lineal + táctil por pantalla, capturas y video |
| [`scripts/mensajes.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/mensajes.sh) | validación de HU07/HU08 y error de carga (modo avión) |
| [`scripts/error_arbol.sh`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/scripts/error_arbol.sh) | árbol de accesibilidad del estado de error |
| [`helper/Ax.java`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/talkback/helper/Ax.java), `helper/ax.jar` | ayudante UiAutomation (`list`, `all`, `next`, `focus N`, `at X Y`, `click`, `clearfocus`, `scroll`) |

Al terminar, el emulador quedó con TalkBack apagado, modo avión apagado y sin toques visibles; en los ajustes de TalkBack siguen activos "Display speech output" y el log VERBOSE.

