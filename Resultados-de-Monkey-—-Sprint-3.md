Resultados de las pruebas de reconocimiento aleatorio de la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3) (sección 5): Monkey (T35, #94) y Monkey mejorado (T36, #95). Los scripts que los generan están en el repositorio, en [`docs/pruebas/sprint-3/monkey/`](https://github.com/AJDeLavalle/App-Vinilos-movil/tree/develop/docs/pruebas/sprint-3/monkey).

**En resumen:** 3 semillas × 5.000 eventos con cada técnica, en el emulador API 29 (Android 10) contra BackVynils local. Sin crashes ni ANR, así que no hubo defectos que reportar como issues. El Monkey normal visitó 7 de 8 pantallas (nunca Crear álbum); el mejorado, las 8.

Videos de una corrida corta con la semilla 9401: [Monkey normal](https://github.com/user-attachments/assets/18af27f1-46ad-4d6a-947f-e729545c2c60) · [Monkey mejorado](https://github.com/user-attachments/assets/9591f552-e0af-4ffd-a9e3-449dccc7d90f).

| Monkey normal | Monkey mejorado |
|---|---|
| https://github.com/user-attachments/assets/18af27f1-46ad-4d6a-947f-e729545c2c60 | https://github.com/user-attachments/assets/9591f552-e0af-4ffd-a9e3-449dccc7d90f |



## Cobertura: Monkey frente a Monkey mejorado

Semillas que visitaron cada pantalla.

| Pantalla | Monkey normal | Monkey mejorado |
|---|---|---|
| HU01 Catálogo de álbumes | 3/3 | 3/3 |
| HU02 Detalle de álbum | 3/3 | 3/3 |
| HU03 Listado de artistas | 3/3 | 3/3 |
| HU04 Detalle de artista | 3/3 | 3/3 |
| HU05 Listado de coleccionistas | 3/3 | 3/3 |
| HU06 Detalle de coleccionista | 3/3 | 3/3 |
| HU07 Crear álbum | 0/3 | 3/3 |
| HU08 Asociar track | 3/3 | 3/3 |
| **Total pantallas** | **7/8** | **8/8** |

## Monkey (T35)

- Fecha: 2026-11-26 16:43
- Dispositivo: Android SDK built for arm64
- Android: 10 (API 29)
- Serial: emulator-5556
- versionName: 2.0
- Commit: 597c12c
- Backend: http://localhost:3000

Comando por semilla (tras `pm clear`):

```
adb shell monkey -p co.edu.uniandes.vinilos -s <semilla> --throttle 200 --pct-touch 55 --pct-motion 20 --pct-nav 10 --pct-majornav 10 --pct-syskeys 0 --pct-rotation 5 -v -v 5000
```

| Semilla | Eventos pedidos | Eventos inyectados | Resultado | Detalle | Pantallas visitadas | Registro |
|---|---|---|---|---|---|---|
| 9401 | 5000 | 5000 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) | [monkey-9401.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/monkey-9401.txt), [logcat](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/monkey-9401-logcat.txt) |
| 9402 | 5000 | 5000 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) | [monkey-9402.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/monkey-9402.txt), [logcat](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/monkey-9402-logcat.txt) |
| 9403 | 5000 | 5000 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) | [monkey-9403.txt](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/monkey-9403.txt), [logcat](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/monkey-9403-logcat.txt) |

Pantallas visitadas por alguna semilla: HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8)

**Resultado global: OK**

## Monkey mejorado (T36)

- Fecha: 2026-11-26 17:33
- Dispositivo: Android SDK built for arm64
- Android: 10 (API 29)
- Serial: emulator-5556
- versionName: 2.0
- Commit: 597c12c
- Backend: http://localhost:3000
- IDs: álbum 100, artista BAND/101, coleccionista 100

Por semilla (tras `pm clear`) y por pantalla:

```
adb shell am start -W -S -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n co.edu.uniandes.vinilos/.MainActivity --es start_route <ruta>
adb shell monkey -p co.edu.uniandes.vinilos -s <semilla> --throttle 200 --pct-touch 55 --pct-motion 20 --pct-nav 10 --pct-majornav 10 --pct-syskeys 0 --pct-rotation 5 -v -v 625
```

| Semilla | Pantalla | Ruta | Abrió | Eventos inyectados | Resultado | Detalle | Pantallas visitadas en la ráfaga |
|---|---|---|---|---|---|---|---|
| 9401 | HU01 | (arranque normal) | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) |
| 9401 | HU02 | albums/100 | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) |
| 9401 | HU03 | artists_tab | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9401 | HU04 | artists/BAND/101 | sí | 625 | OK | - | HU02 HU04 HU05 HU06 HU08 (5/8) |
| 9401 | HU05 | collectors_tab | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9401 | HU06 | collectors/100 | sí | 625 | OK | - | HU02 HU03 HU04 HU06 HU08 (5/8) |
| 9401 | HU07 | create_album | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU07 HU08 (7/8) |
| 9401 | HU08 | albums/100/tracks/new | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9402 | HU01 | (arranque normal) | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) |
| 9402 | HU02 | albums/100 | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9402 | HU03 | artists_tab | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9402 | HU04 | artists/BAND/101 | sí | 625 | OK | - | HU02 HU04 HU05 HU06 HU08 (5/8) |
| 9402 | HU05 | collectors_tab | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9402 | HU06 | collectors/100 | sí | 625 | OK | - | HU02 HU03 HU04 HU06 HU08 (5/8) |
| 9402 | HU07 | create_album | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU07 HU08 (8/8) |
| 9402 | HU08 | albums/100/tracks/new | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) |
| 9403 | HU01 | (arranque normal) | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU08 (5/8) |
| 9403 | HU02 | albums/100 | sí | 625 | OK | AVISO: Monkey activó el modo avión | HU01 HU02 HU03 HU04 HU08 (5/8) |
| 9403 | HU03 | artists_tab | sí | 625 | OK | - | HU02 HU03 HU04 HU08 (4/8) |
| 9403 | HU04 | artists/BAND/101 | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU08 (5/8) |
| 9403 | HU05 | collectors_tab | sí | 625 | OK | - | HU02 HU03 HU04 HU05 HU06 HU08 (6/8) |
| 9403 | HU06 | collectors/100 | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU05 HU06 HU08 (7/8) |
| 9403 | HU07 | create_album | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU07 HU08 (6/8) |
| 9403 | HU08 | albums/100/tracks/new | sí | 625 | OK | - | HU01 HU02 HU03 HU04 HU08 (5/8) |

Registros completos en la wiki: 9401: [salida](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/mejorado-9401.txt) y [logcat](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/mejorado-9401-logcat.txt), 9402: [salida](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/mejorado-9402.txt) y [logcat](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/mejorado-9402-logcat.txt), 9403: [salida](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/mejorado-9403.txt) y [logcat](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/monkey/mejorado-9403-logcat.txt).

**Resultado global: OK**

## Cómo repetirlo

En macOS, Linux o Windows (desde Git Bash o WSL; en PowerShell no corren), con un emulador encendido y el backend local en `localhost:3000`:

```bash
./gradlew installDebug
EVENTOS=600 SEMILLAS=9401 docs/pruebas/sprint-3/monkey/monkey.sh
EVENTOS_POR_PANTALLA=75 SEMILLAS=9401 docs/pruebas/sprint-3/monkey/monkey-mejorado.sh
```

Con la misma semilla se repite la misma secuencia de eventos. Cada script imprime `RESULTADO: OK` o `FALLA` y las pantallas visitadas. Detalle en el [README de Monkey](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/develop/docs/pruebas/sprint-3/monkey/README.md).
