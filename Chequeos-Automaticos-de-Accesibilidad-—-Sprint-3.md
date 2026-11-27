Las pruebas de UI revisan la accesibilidad de cada pantalla con **Accessibility Test Framework (ATF)**, el mismo motor del [Accessibility Scanner](./Accessibility-Scanner-%E2%80%94-Sprint-3). Si una pantalla tiene, por ejemplo, un botón sin nombre para TalkBack, la prueba falla. Tarea T32 (#91); forma parte de la sección 6 de la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3).

**En resumen:** 66 pruebas en verde en API 37, 29 y 22. ATF revisa 41 estados de las 8 pantallas y la barra inferior, y detectó cada una de las mutaciones que le metimos a propósito. No encontró defectos nuevos después de T31.

**Corte de las cifras:** las 66 pruebas (13 en `AccessibilitySemanticsTest`) son de la corrida del [PR #107](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/107). La regresión final sobre `6326c89` tiene 77 pruebas (14 en `AccessibilitySemanticsTest`, más las de `StartRouteTest` y `TestTagsResourceIdTest`); ver [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).

## Cómo funciona

| Pieza | Qué hace | Código |
|---|---|---|
| Activación | Una línea activa ATF en todas las pruebas E2E existentes: revisa la pantalla antes de cada clic, scroll o texto escrito. | [`AccessibilityChecks.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/6326c89f115e6bfe3998fd397fd41e37b83d22f7/app/src/androidTest/java/co/edu/uniandes/vinilos/testutil/AccessibilityChecks.kt#L11) |
| Suite dedicada | Recorre las 8 pantallas en **todos sus estados** (carga, vacío, error, éxito, formulario con errores), incluso los que no tienen ningún clic. | [`AccessibilityChecksTest.kt`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/6326c89f115e6bfe3998fd397fd41e37b83d22f7/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AccessibilityChecksTest.kt#L99) |
| Canario | Monta a propósito un botón sin nombre y exige que ATF lo rechace. Así, si ATF dejara de funcionar sin avisar, esta prueba falla. | [`canario_…`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/6326c89f115e6bfe3998fd397fd41e37b83d22f7/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/AccessibilityChecksTest.kt#L442) |
| Dependencia | `ui-test-junit4-accessibility`, versión del BOM de Compose. | [`libs.versions.toml`](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/6326c89f115e6bfe3998fd397fd41e37b83d22f7/gradle/libs.versions.toml) |

Revisa 14 reglas del preset `LATEST` de ATF, entre ellas: elemento sin texto para TalkBack, contraste de texto e imágenes, tamaño táctil, texto duplicado y orden de recorrido. Solo los resultados de severidad **error** hacen fallar la prueba.

## Resultados

| Dispositivo | ¿ATF revisa? | Pruebas | Resultado |
|---|---|---:|---|
| API 37 (emulador) | **Sí** | 66 | ✅ 66 pasan |
| API 29 (emulador) | No | 66 | ✅ 65 pasan, 1 omitida (el canario) |
| API 22 (emulador) | No | 66 | ✅ 65 pasan, 1 omitida (el canario) |

**Por qué solo en API 37:** con Compose, ATF solo puede leer la pantalla desde Android 14 (API 34). En API 29 y 22 las pruebas siguen corriendo y comprueban que la app funciona, pero sin la revisión de accesibilidad. [Resultado de cada prueba por API](./Chequeos-Automaticos-—-Detalle-de-Pruebas).

**Costo:** la suite completa en API 37 pasó de 167 s a 174 s.

## Hallazgos

No hubo defectos nuevos en la app. Hubo **un falso positivo**: en Crear álbum, con el teclado abierto, ATF ve un campo recortado en el borde de la pantalla y lo marca como «sin texto». Se suprimió **solo ese caso** (ese campo y esa regla) y se comprobó con una mutación que cualquier otro problema en el mismo formulario sigue fallando. [Ver la supresión](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/6326c89f115e6bfe3998fd397fd41e37b83d22f7/app/src/androidTest/java/co/edu/uniandes/vinilos/ui/CreateAlbumTest.kt#L64).

## Prueba de que los chequeos sí detectan problemas (mutaciones)

Rompimos la app a propósito, corrimos las pruebas y deshicimos el cambio:

| Qué se rompió | Resultado en API 37 |
|---|---|
| Botón «Reintentar» sin texto | ❌ Falla, como debe |
| Botón flotante «Crear álbum» sin descripción | ❌ Falla en la suite dedicada **y** en una E2E existente |
| Botón «Volver» de la barra superior sin descripción | ❌ Falla |
| Botón sin nombre en el formulario donde está la supresión | ❌ Falla: la supresión no tapa otros problemas |
| El mismo botón flotante, pero en API 29 | ✅ Pasa: confirma que ATF no revisa en esa versión |
