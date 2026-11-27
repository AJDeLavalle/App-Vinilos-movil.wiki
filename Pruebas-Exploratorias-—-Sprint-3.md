# Pruebas Exploratorias — Sprint 3

20 casos de exploración (T38, #97) sobre las 8 HU, según la sección 5.6 de la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3). La exploración fue **asistida por un agente**: un agente de IA diseñó cada caso, manejó el emulador por `adb` como lo haría una persona intentando romper la app (cortar la red, rotar, matar el proceso, datos extremos, toques repetidos) y juzgó el resultado. Cada caso quedó grabado.

**Entorno:** APK debug de `develop` (1883105) en el emulador Android 10 (API 29), contra el backend local. **Resultado:** 17 casos OK y 3 fallos, registrados como issues pendientes: [DEF-11 #114](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/114) (baja), [DEF-12 #115](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/115) (media/baja) y [DEF-13 #116](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/116) (baja/media). Scripts reutilizables: [`scripts/`](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/exploratorias/scripts/lib.sh) (`lib.sh` y `exNN.sh`).

| ID | HU | Familia | Precondición | Pasos | Resultado esperado | Resultado obtenido | OK/Falla | Evidencia |
|---|---|---|---|---|---|---|---|---|
| EX01 | HU01 | Pérdida de red | Backend sano, modo avión ON | 1) Arrancar catálogo sin red. 2) Apagar modo avión sin tocar nada. 3) Tocar Reintentar. 4) Con red OFF, ir a pestaña Artistas y volver a Álbumes | Mensaje de error con Reintentar; tras Reintentar con red, la lista carga; el error de una pestaña no rompe las demás | "No pudimos conectarnos con el servidor. Revisa tu conexión." + Reintentar; al volver la red sigue el error hasta tocar Reintentar (carga la lista); Artistas sin red muestra su propio error; volver a Álbumes conserva la lista ya cargada; sin crash | OK | [video](https://github.com/user-attachments/assets/7cb73e75-3c9e-435a-89ea-d23324d65ea3) |
| EX02 | HU01 / HU02 | Doble toque / navegación rápida | Catálogo cargado | 1) 30 toques seguidos alternando las 3 pestañas sin pausa. 2) Doble toque sobre una tarjeta. 3) Un Atrás. 4) Triple toque sobre otra tarjeta y Atrás | App estable; un solo detalle apilado; un Atrás vuelve al catálogo | Sin crash, termina en catálogo; doble y triple toque generan UN solo destino (logcat VinilosNav, 1 línea); un Atrás vuelve al catálogo | OK | [video](https://github.com/user-attachments/assets/9e482413-60b6-49c5-b0f8-81e9583cf6b7) |
| EX03 | HU02 | Rotación + fuente 200 % | Álbum 100 (con 2 tracks y 1 comentario) | 1) Abrir detalle. 2) Scroll. 3) Rotar a horizontal, scroll, volver a vertical. 4) font_scale 2.0 y recorrer el detalle | Contenido íntegro tras rotar; texto grande legible y desplazable | Contenido íntegro en ambas orientaciones, sin crash. Con 200 % legible y desplazable. Ver observaciones UX-1 y UX-2 | OK (+UX) | [video](https://github.com/user-attachments/assets/f3b5f6fc-948a-469b-8591-a17fab224a41) |
| EX04 | HU02 | Datos extremos (id) | App cerrada | Abrir `albums/99999`, `/0`, `/-5`, `/abc`, `/2147483648`, `/1e3`; Atrás desde el "no existe" | Álbum inexistente → mensaje claro; rutas inválidas no deben tumbar la app | 99999, 0, -5 → "El álbum que buscas no existe." + Volver; abc, 2147483648, 1e3 → ruta no válida, se queda en el catálogo; ningún crash | OK | [video](https://github.com/user-attachments/assets/1707fab7-ca52-4d05-9d86-83da666ceca3) |
| EX05 | HU03 / HU04 | Pérdida de red a mitad del flujo | Lista de artistas cargada | 1) Abrir Artistas. 2) Modo avión ON. 3) Tocar Queen. 4) Atrás y volver a entrar. 5) Red ON y Reintentar | Error con Reintentar en el detalle; recuperación al volver la red | Detalle muestra error + Reintentar; Atrás lleva a la lista; reentrar sin red repite el error; con red y Reintentar carga el detalle completo | OK | [video](https://github.com/user-attachments/assets/dec97599-ca59-4ced-8383-f9c07d18997b) |
| EX06 | HU04 | Datos extremos (tipo/id de artista) + Atrás repetido | App cerrada | A) Rutas `artists/BAND/100`, `MUSICIAN/101`, `BAND/99999`, `FOO/101`, `musician/101`. B) álbum→artista→álbum ×4 y 12 Atrás | Tipo/id equivocado → "no existe"; sin crash | BAND/100, MUSICIAN/101, BAND/99999 → "El artista que buscas no existe."; **`artists/FOO/101` y `artists/musician/101` → CRASH** `IllegalArgumentException: No enum constant ...ArtistType.FOO` (ArtistDetailViewModel.kt:35). Circular ×4 apila 9 destinos: hacen falta 8 Atrás para volver al catálogo | **Falla** (F1, baja) | [video](https://github.com/user-attachments/assets/f676505e-0c0a-487b-a35d-4bdda15b0c9b) · [crash.log](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/exploratorias/EX06/crash.log) · [crash_ruta_artists_FOO_101.log](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/exploratorias/EX06/crash_ruta_artists_FOO_101.log) · [crash_ruta_artists_musician_101.log](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/exploratorias/EX06/crash_ruta_artists_musician_101.log) |
| EX07 | HU05 / HU06 | Rotación repetida + fuente 200 % | Lista de coleccionistas | 6 rotaciones seguidas; font 2.0 + horizontal en la lista; abrir Manolo Bellon en horizontal con 2.0; volver a vertical y scroll | Sin crash; contenido accesible | Sin crash. Con 200 % horizontal solo cabe una tarjeta; detalle legible y desplazable. Ver UX-1 y UX-2 | OK (+UX) | [video](https://github.com/user-attachments/assets/f4acece3-3651-4009-b91c-47b21c7c56d8) |
| EX08 | HU06 | Segundo plano / muerte del proceso | Detalle de coleccionista (100) | 1) HOME + `am kill` + Recientes. 2) Atrás. 3) HOME y volver con el ícono del launcher (navegando por UI). 4) Ráfaga de 5 Atrás | Restaura el detalle tras matar el proceso; Atrás sale al catálogo; salida limpia | El detalle se restaura (nav restaurada); Atrás → catálogo; ícono tras navegar por UI conserva el detalle; ráfaga de 5 Atrás sale de la app sin crash. (Volver con el ícono tras arrancar con `am start` sin LAUNCHER abre el catálogo: artefacto del arranque, `EX08b`) | OK | [EX08](https://github.com/user-attachments/assets/aca1d5ec-6d53-4a84-a2d7-64f5b7c79a76) · [EX08b_icono](https://github.com/user-attachments/assets/ab05b798-bb9f-4d7d-8f28-8b0d00a12959) · [EX08c_icono_real](https://github.com/user-attachments/assets/f8e289af-2e98-419f-bf8e-70798b4348d3) |
| EX09 | HU07 | Datos extremos (vacíos/espacios) | `create_album` limpio | 1) Guardar con todo vacío. 2) Escribir en un campo con error. 3) Nombre solo espacios. 4) Entrar a Fecha y salir sin escribir | Errores por campo, foco al primero inválido, nada se crea | Errores en rojo por campo ("Ingresa el nombre del álbum.", "Selecciona un artista." …), foco y teclado en Nombre; el error se limpia al escribir; solo espacios = vacío; Fecha vacía al perder foco → "Ingresa una fecha válida"; backend 6→6 álbumes | OK | [video](https://github.com/user-attachments/assets/76aeca09-04d7-4bf2-9588-0fcc9c8f37fe) |
| EX10 | HU07 | Rotación con formulario lleno | Formulario lleno sin guardar | Rotar a horizontal, volver; abrir desplegable Artista y rotar con él abierto | Conserva todos los datos | Conserva nombre, artista, género, sello, fecha, URL y descripción; el desplegable se cierra al rotar sin perder datos. UX-2 | OK (+UX) | [video](https://github.com/user-attachments/assets/69c8a98e-1f4e-4bf9-a0e4-7080e8ac8005) |
| EX11 | HU07 | Datos extremos (longitudes, URL) | `create_album` | Nombre 101 y 100 car.; Descripción 501 y 500; URL: ftp://, "http://a b", "https://", "hola", "javascript:alert(1)", HTTP://EXAMPLE.COM/a.jpg, "https://x", con espacios alrededor | Límites 100/500 respetados; URL solo http(s) | 101 → "El nombre admite hasta 100 caracteres."; 100 → sin error; 501 → "La descripción admite hasta 500 caracteres."; 500 OK; URLs inválidas → "Ingresa una URL válida."; HTTP:// en mayúsculas, "https://x" (sin punto) y con espacios → aceptadas. (Primer intento perdió caracteres por carrera de `input text`+cierre de teclado: artefacto de adb) | OK | [video](https://github.com/user-attachments/assets/956a0563-16eb-4e32-8ae4-57c4190db31b) |
| EX12 | HU07 | Datos extremos (fechas) | `create_album` | 20 fechas: 31/02/2020, 29/02/2023, 29/02/2024, 00/01/2020, 01/00/2020, 32/01/2020, 01/13/2020, 1/1/2020, 2020-01-01, 01-01-2020, 01/01/20, ab/cd/efgh, 01/01/0000, 01/01/0001, 01/01/1000, 01/01/2099, hoy, mañana, con espacios, 01/01/2020x | Imposibles y futuras rechazadas; reales aceptadas | Imposibles/mal formadas → "Ingresa una fecha válida (DD/MM/AAAA)."; 2099 y mañana → "La fecha no puede ser futura."; 29/02/2024, hoy (26/11/2026), con espacios, 0001 y 1000 → válidas. UX-3 | OK (+UX) | [video](https://github.com/user-attachments/assets/2ddf1d22-5425-44e8-873e-934e0c3f73ea) |
| EX13 | HU07 | Datos extremos (especiales y emojis) | Backend sano | Nombre de 100 car. con `< > & " ' % $ ; { }`; artista Queen, Salsa, Fania; fecha 01/01/1000; descripción con salto de línea y 4 emojis (selector emoji con Enter largo); Guardar; ver catálogo y detalle | Se guarda íntegro y se muestra bien | Guardado (API id 3, datos íntegros); catálogo y detalle muestran el nombre en 4 líneas, el salto de línea y los emojis correctamente | OK | [video](https://github.com/user-attachments/assets/2d98911f-73eb-4d35-bbee-51fea1ff5125) |
| EX14 | HU07 | Doble toque | Formulario válido | 3 toques seguidos en Guardar álbum | Un solo álbum | Un solo álbum (id 4). El 2º/3º toque cae sobre el catálogo ya visible y abre el detalle de la tarjeta bajo el dedo (comportamiento normal de Android) | OK (+obs) | [video](https://github.com/user-attachments/assets/05383e3a-4850-4041-872b-a9076fc3286d) |
| EX15 | HU07 | Pérdida de red al guardar | Formulario válido, modo avión ON | 1) Guardar sin red. 2) Ver datos. 3) Red ON y Guardar | Error de red, datos conservados, un solo álbum al reintentar | "No pudimos conectarnos con el servidor. Revisa tu conexión."; nada creado (8→8); formulario conserva los datos; con red se crea UN álbum (id 5) | OK | [video](https://github.com/user-attachments/assets/914dc770-2912-49ad-9d3f-6b40ed39daa2) |
| EX16 | HU07 | Atrás a mitad de un envío / proceso muerto | Backend bloqueado solo en el AVD con iptables (A); backend sano (B) | A) Guardar con petición colgada ("Guardando…") y Atrás. B) Guardar y `am force-stop` inmediato | A) sin pérdidas ni crash; B) estado consistente | A) Atrás cierra el formulario durante el envío sin confirmar; no se crea nada, sin crash. **B) álbum creado SIN artista** (API ids 7 y 8, `performers: []`); el catálogo lo muestra sin línea de artista | **Falla** (F2, media/baja) | [video](https://github.com/user-attachments/assets/34ec4791-1a0d-48e3-9230-aaa6dc2c4c73) |
| EX17 | HU08 | Datos extremos (track) | `albums/3/tracks/new` | Todo vacío; nombre solo espacios; duraciones 0:00, 00:00, 99:99, 1:60, abc, 5:05:05, -1:00, 100:00, 5:5, 5:05, 12:34, "  3:45  ", 0:01, 59:59; nombre 101 car. | mm:ss válido; resto rechazado | Vacío → "Ingresa el nombre del track." y "Ingresa la duración."; inválidas → "Ingresa una duración válida (mm:ss)."; 5:05, 12:34, 0:01, 59:59 y con espacios válidas; 101 → "El nombre admite hasta 100 caracteres."; no se guardó nada | OK | [video](https://github.com/user-attachments/assets/d8488c2d-d5c4-46ff-9348-37f30a071486) |
| EX18 | HU08 | Rotación + doble toque + red | `albums/3/tracks/new` | Rellenar y rotar; triple toque en Asociar track; segundo track con red OFF y luego ON | Datos conservados; un solo track; error de red claro | Rotar conserva nombre y duración; triple toque → UN track; sin red → mensaje de red y nada guardado; con red → UN track | OK | [video](https://github.com/user-attachments/assets/fd68dbc9-53d9-4b28-afd5-d56e362d0574) |
| EX19 | HU07 | Segundo plano / muerte del proceso | Formulario lleno | HOME 5 s y volver; HOME + `am kill` y volver por Recientes; Atrás | Conservar lo escrito | Con proceso vivo conserva todo; **tras matar el proceso el formulario vuelve VACÍO** (se pierde todo lo escrito); Atrás → catálogo sin crash | **Falla** (F3, baja/media) | [video](https://github.com/user-attachments/assets/65e52865-64a5-4a83-8383-35b8364f355c) |
| EX20 | HU07 / HU08 | Fuente 200 % | font_scale 2.0 | Crear álbum (arriba, abajo, errores) y Asociar track con 2.0; (dark mode: no ejecutable) | Formularios usables y legibles | Usables; botón Guardar alcanzable; "Coleccionistas" se parte a mitad de palabra y su icono se desalinea (UX-1). **Modo oscuro no probado**: el emulador no lo activa | OK (+UX) | [video](https://github.com/user-attachments/assets/7b7a201e-8319-4023-af36-5b75d4aad966) |

**Videos (se reproducen en la página):**

**EX01**

https://github.com/user-attachments/assets/7cb73e75-3c9e-435a-89ea-d23324d65ea3

**EX02**

https://github.com/user-attachments/assets/9e482413-60b6-49c5-b0f8-81e9583cf6b7

**EX03**

https://github.com/user-attachments/assets/f3b5f6fc-948a-469b-8591-a17fab224a41

**EX04**

https://github.com/user-attachments/assets/1707fab7-ca52-4d05-9d86-83da666ceca3

**EX05**

https://github.com/user-attachments/assets/dec97599-ca59-4ced-8383-f9c07d18997b

**EX06**

https://github.com/user-attachments/assets/f676505e-0c0a-487b-a35d-4bdda15b0c9b

**EX07**

https://github.com/user-attachments/assets/f4acece3-3651-4009-b91c-47b21c7c56d8

**EX08 — EX08.mp4**

https://github.com/user-attachments/assets/aca1d5ec-6d53-4a84-a2d7-64f5b7c79a76

**EX08 — EX08b_icono.mp4**

https://github.com/user-attachments/assets/ab05b798-bb9f-4d7d-8f28-8b0d00a12959

**EX08 — EX08c_icono_real.mp4**

https://github.com/user-attachments/assets/f8e289af-2e98-419f-bf8e-70798b4348d3

**EX09**

https://github.com/user-attachments/assets/76aeca09-04d7-4bf2-9588-0fcc9c8f37fe

**EX10**

https://github.com/user-attachments/assets/69c8a98e-1f4e-4bf9-a0e4-7080e8ac8005

**EX11**

https://github.com/user-attachments/assets/956a0563-16eb-4e32-8ae4-57c4190db31b

**EX12**

https://github.com/user-attachments/assets/2ddf1d22-5425-44e8-873e-934e0c3f73ea

**EX13**

https://github.com/user-attachments/assets/2d98911f-73eb-4d35-bbee-51fea1ff5125

**EX14**

https://github.com/user-attachments/assets/05383e3a-4850-4041-872b-a9076fc3286d

**EX15**

https://github.com/user-attachments/assets/914dc770-2912-49ad-9d3f-6b40ed39daa2

**EX16**

https://github.com/user-attachments/assets/34ec4791-1a0d-48e3-9230-aaa6dc2c4c73

**EX17**

https://github.com/user-attachments/assets/d8488c2d-d5c4-46ff-9348-37f30a071486

**EX18**

https://github.com/user-attachments/assets/fd68dbc9-53d9-4b28-afd5-d56e362d0574

**EX19**

https://github.com/user-attachments/assets/65e52865-64a5-4a83-8383-35b8364f355c

**EX20**

https://github.com/user-attachments/assets/7b7a201e-8319-4023-af36-5b75d4aad966


## Fallos encontrados (severidad propuesta y cómo reproducirlos)

**F1 — [DEF-11 #114](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/114). Crash con tipo de artista inválido (baja).** `artists/FOO/101` o `artists/musician/101` tumban la app: `ArtistType.valueOf` sin controlar en `ArtistDetailViewModel.kt:35` (`IllegalArgumentException`). Repro: `adb shell am start -W -S -n co.edu.uniandes.vinilos/.MainActivity --es start_route artists/FOO/101` (solo debug; el manifiesto no declara deep links, así que no es alcanzable por un usuario). Id/tipo cruzados (`BAND/100`) sí se manejan bien. Evidencia: ver la fila del caso en la tabla.

**F2 — [DEF-12 #115](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/115). Álbum huérfano si la app muere entre los dos pasos de la creación (media/baja).** La creación hace `POST /albums` y luego asocia el artista; si el proceso muere (o la corrutina se cancela) entre ambos, queda un álbum sin artista y la app no ofrece forma de repararlo (el "Reintentar asociación" solo vive en la sesión). Repro: llenar Crear álbum, tocar Guardar y matar la app de inmediato (`input tap <Guardar>; am force-stop co.edu.uniandes.vinilos`); `GET /albums/<id>` devuelve `performers: []`. Evidencia: ver la fila del caso en la tabla (API ids 7 y 8; captura `04_B_catalogo_con_huerfano.png`). Atrás durante el envío cierra el formulario sin avisar si se guardó (A); en esa prueba la petición nunca llegó al backend, así que no se creó nada.

**F3 — [DEF-13 #116](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/116). El formulario Crear álbum se pierde tras la muerte del proceso (baja/media).** Con datos escritos: HOME, `am kill co.edu.uniandes.vinilos`, volver desde Recientes → la pantalla se restaura vacía. Repro: ver `casos/EX19/` (también se puede provocar con "No mantener actividades"). Rotación sí conserva los datos (EX10), por lo que el estado vive en el ViewModel pero no se guarda en `SavedStateHandle`/`rememberSaveable`.

## Observaciones de UX (no son fallos)

- UX-1 (**ya corregido** en [#113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113), integrado después de esta corrida): con fuente al 200 % la etiqueta "Coleccionistas" de la barra inferior se parte en mitad de palabra ("Coleccioni/stas") y desalinea su icono (EX03, EX07, EX20).
- UX-2: en horizontal la barra superior más la barra inferior de pestañas (también visible en los formularios) dejan ~1–2 campos visibles; con fuente al 200 % solo cabe una tarjeta en la lista de coleccionistas (EX03, EX07, EX10, EX18).
- UX-3: la fecha se escribe a mano como DD/MM/AAAA, sin selector; `1/1/2020` se rechaza (hay que poner ceros) y se aceptan años como 0001 o 1000 (EX12).
- UX-4: navegar álbum→artista→álbum repetidamente apila un destino por salto (9 destinos → 8 Atrás para volver al catálogo) (EX06).
- UX-5: Atrás en un formulario con datos lo cierra sin confirmación (EX16A).
- UX-6: el selector de emojis solo aparece desde el Enter largo del campo multilínea; en los demás campos el teclado AOSP no lo ofrece (limitación de la herramienta, no de la app).
- UX-7: una URL como `https://x` (sin dominio) pasa la validación de portada (EX11).

## Notas del entorno y limitaciones

- Latencia de red del emulador (`adb emu network delay/speed`) no afecta a `10.0.2.2`; para colgar una petición se usó `adb root` + `iptables -I OUTPUT -d 10.0.2.2 -p tcp --dport 3000 -j DROP` solo dentro del AVD, retirado y verificado (0 reglas) al terminar; `adb unroot` restaurado. No se tocó el backend ni su contenedor.
- Modo oscuro no se pudo activar en el emulador (`cmd uimode night` / `ui_night_mode=2` quedan en "Night mode: no"): no hay resultado de tema oscuro.
- Los casos de ruta inválida (EX04, EX06) y `am kill` usan atajos de debug; no equivalen a flujos de usuario real salvo F2/F3, que sí se reproducen con acciones de usuario (cerrar la app desde Recientes con proceso en segundo plano matado).
- Matar el proceso se hizo con `am kill` (proceso en segundo plano) y `am force-stop` (EX16B).

## Datos de prueba dejados en el backend local (no se borró nada)

Álbumes: id 3 (EX13), 4 (EX14), 5 (EX15), 6 y 7 (EX16 intento previo, 6 con artista, 7 huérfano), 8 (EX16B, huérfano). Tracks en el álbum 3: "EX18 tema uno" (3:45) y "EX18 sin red" (2:10). Los ids 1 y 2 (Siembra, Innuendo) ya existían de otras corridas. Total álbumes ahora: 12.

## Estado final

Modo avión OFF, wifi/datos ON, rotación automática, `font_scale 1.0`, `show_touches 0`, sin reglas iptables, backend local encendido (12 álbumes por `curl`).
