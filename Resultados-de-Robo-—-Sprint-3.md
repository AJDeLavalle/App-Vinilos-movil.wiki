# Resultados de Robo — Sprint 3

Exploración sistemática con la prueba Robo de Firebase Test Lab (T37, #96), según la sección 5.5 de la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3). Robo recorre la app de forma sistemática: lee cada pantalla, toca cada elemento y sigue cada camino nuevo, en teléfonos de la nube de Google.

**En resumen:** 3 corridas en 2 dispositivos, **sin crashes de la app** en ninguna. Sin ayuda, Robo llega a todas las pantallas pero no completa los formularios; con un guion crea un álbum y asocia tracks de punta a punta.

## Configuración

- **APK:** release de `develop` (apunta al backend de Heroku), firmado con la clave de depuración.
- **Dispositivos:** el físico más antiguo disponible en Test Lab y el virtual más reciente:
  - **F01L** (Fujitsu, físico), Android 8.1, API 27.
  - **MediumPhone** (virtual), Android 17, API 37.
- **Idioma:** español, orientación vertical, 5 minutos por corrida.

## Las tres corridas

| Corrida | Qué recibe Robo | API 37 (virtual) | API 27 (físico) |
|---|---|---|---|
| **1. Sin guion** | Nada: explora solo | Pasó. **8/8 pantallas.** Abre los formularios, los desplegables y prueba Guardar; las validaciones rechazan sus datos y no guarda. | Pasó. **7/8 pantallas** (no entra a Asociar track). |
| **2. Con datos** (`--robo-directives`) | Valores válidos para los campos de texto y la orden de pulsar Guardar álbum | Pasó. Llena nombre, fecha, portada y descripción con datos válidos, pero no elige Artista, Género ni Sello y se queda pulsando Guardar. | Pasó. Igual. |
| **3. Con guion** (`--robo-script`) | Un guion que crea un álbum completo, más datos válidos para Asociar track | Pasó. **El guion completa 12/12 pasos**: crea el álbum «Robo prueba Sprint 3» y luego Robo asocia tracks «Pista Robo prueba» a varios álbumes. | Test Lab la marca *Failed* porque el guion se detuvo en el paso 8/12 (en esta pantalla pequeña el menú de Sello tapa el campo siguiente); **no hubo crash** y Robo siguió explorando y asoció un track. |

En el log de la corrida 1 en el F01L aparece un crash, pero es del launcher del teléfono (`com.fujitsu.mobile_phone.klaushome`), no de Vinilos.

Los álbumes y tracks con «Robo» en el nombre del backend de Heroku son de la corrida 3 y se dejaron como evidencia de que el flujo funciona.

## Evidencia

| Corrida | API 37 (virtual) | API 27 (físico) |
|---|---|---|
| 1. Sin guion | [video](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/sin-guion-mediumphone-api37.mp4) · [pantallas](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/sin-guion-mediumphone-api37.png) | [video](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/sin-guion-f01l-api27.mp4) · [pantallas](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/sin-guion-f01l-api27.png) |
| 2. Con datos | [video](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guiado-mediumphone-api37.mp4) · [pantallas](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guiado-mediumphone-api37.png) | [video](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guiado-f01l-api27.mp4) · [pantallas](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guiado-f01l-api27.png) |
| 3. Con guion | [video](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guion-mediumphone-api37.mp4) · [pantallas](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guion-mediumphone-api37.png) | [video](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guion-f01l-api27.mp4) · [pantallas](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/guion-f01l-api27.png) |

«Pantallas» es la secuencia de capturas que tomó Robo en cada paso. Guion usado: [robo-script.json](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/robo/robo-script.json). Datos de la corrida 2: nombre «Robo prueba Sprint 3», fecha 15/06/2020, portada de Wikimedia y descripción; track «Pista Robo prueba», 03:45.

## Qué hizo falta en la app

Para que Robo (y cualquier herramienta basada en uiautomator) pueda ubicar los campos por id, la app expone sus `testTag` de Compose como `resource-id` (`testTagsAsResourceId` en la raíz de la interfaz). Sin eso, las órdenes de Robo no encuentran los campos. Las opciones de los desplegables no tienen id; el guion las elige por su texto.
