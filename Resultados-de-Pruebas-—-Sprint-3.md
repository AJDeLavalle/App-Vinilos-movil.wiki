Resumen de todas las pruebas del Sprint 3, según la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3). La regresión automatizada (unitarias, E2E, ATF y Lint) corresponde al código final de `develop` (commit `6326c89`, 26-nov). Las corridas de reconocimiento y de accesibilidad (Monkey, TalkBack, exploratorias y Accessibility Scanner) se hicieron en commits previos del sprint, indicados en cada reporte, y desde entonces no hubo cambios funcionales salvo la corrección de la barra inferior con fuente al 200 % ([PR #113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113)) y los ajustes del Accessibility Scanner (T45, [PR #118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118), con correcciones del review en [PR #119](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/119)), que cambian textos y semántica de accesibilidad. Cada sección enlaza a su página con el detalle y la evidencia.

## Regresión automatizada (contra daños colaterales)

Verificaciones independientes del dispositivo, sobre `6326c89`: **unitarias (JUnit) 105/105** y **Android Lint (`checkAllWarnings`) 0 issues**.

| Nivel | API 22 (Android 5.1, mínima) | API 29 (Android 10) | API 37 (Android 17) |
|---|---|---|---|
| E2E (Espresso y Compose UI Test) | **76/77, 1 omitida** | **76/77, 1 omitida** | **77/77** |
| Chequeos automáticos de accesibilidad (ATF) | no aplica (solo API ≥ 34) | no aplica | activos en todas las E2E |

**Limitación:** la regresión E2E se ejecutó solo en los 3 emuladores (API 22, 29 y 37); no hubo teléfonos propios conectables en esta iteración. Los únicos dispositivos físicos usados fueron el Motorola Edge 40 y el POCO X7 Pro (Accessibility Scanner) y el Fujitsu F01L de Firebase Test Lab (Robo).

La prueba omitida en API 22 y API 29 es el canario de ATF (`canario_elementoInteractivoSinEtiqueta_fallaConAtf`), que solo aplica en API ≥ 34; en las salidas de instrumentación aparece con `STATUS_CODE: -4` y las otras 76 con `STATUS_CODE: 0`.

Las 77 E2E son las 43 de los sprints anteriores (sin cambios en sus aserciones) más 34 nuevas de este sprint (43 + 34 = 77): accesibilidad (14 de semántica y 10 de chequeos automáticos), apertura directa de pantallas para Monkey (7) e ids para herramientas de exploración (3).

Reportes: [JUnit API 37](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/junit-api37.xml) · [salida API 29](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/instrument-api29.txt) · [salida API 22](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/instrument-api22.txt) · [Lint](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/lint.txt).

## Pruebas de reconocimiento

| Prueba | Resultado | Detalle |
|---|---|---|
| Aleatoria: Monkey (3 semillas × 5.000 eventos) | Sin crashes ni ANR; 7/8 pantallas | [Resultados de Monkey — Sprint 3](./Resultados-de-Monkey-%E2%80%94-Sprint-3) |
| Aleatoria dirigida: Monkey mejorado | Sin crashes ni ANR; 8/8 pantallas | [Resultados de Monkey — Sprint 3](./Resultados-de-Monkey-%E2%80%94-Sprint-3) |
| Exploración sistemática: Firebase Robo (3 corridas, teléfono físico Android 8.1 y virtual Android 17) | Sin crashes de la app; con guion crea un álbum y asocia tracks (en API 27 el guion se detuvo en el paso 8/12 por la pantalla pequeña, sin crash) | [Resultados de Robo — Sprint 3](./Resultados-de-Robo-%E2%80%94-Sprint-3) |
| Exploración asistida por agente (20 casos) | 17 OK, 3 fallos | [Pruebas Exploratorias — Sprint 3](./Pruebas-Exploratorias-%E2%80%94-Sprint-3) |

## Accesibilidad

| Revisión | Resultado | Detalle |
|---|---|---|
| Chequeos automáticos (ATF) en las 8 pantallas | 0 errores; 1 falso positivo suprimido y justificado | [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3) |
| Recorrido con TalkBack de las 8 pantallas | Todo alcanzable y etiquetado; 3 hallazgos de severidad media y varios de baja | [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) |
| Accessibility Scanner (2 teléfonos físicos; antes y después de las mejoras de accesibilidad, T31, [PR #105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105), y de sus ajustes, T45, [PR #118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118)) | Motorola Edge 40 (Android 15): de 14 a 22 sugerencias con T31 (las 8 nuevas son «Texto no expuesto: Ver detalles» en las tarjetas) y de 22 a **10** tras T45 ([#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117), [PR #118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118)). POCO X7 Pro (Android 16): de 16 a 23 con T31. Las 10 restantes son la advertencia general de Jetpack Compose y el texto dentro de una portada | [Accessibility Scanner — Sprint 3](./Accessibility-Scanner-%E2%80%94-Sprint-3) |
| Escala de fuente al 200 % | La barra inferior partía «Coleccionistas» con fuente al 200 %; se corrigió en [PR #113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113) y quedó cubierto por la prueba `barraInferior_conFuenteAl200_noPartePalabrasEnAncho360` | [Defectos del sprint](#defectos-del-sprint) |
| Contraste de color | Prueba unitaria `ColorContrastTest` sobre las paletas clara y oscura (4,5:1 en los pares de texto y fondo evaluados), agregada en [PR #105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105) | [Estrategia de Pruebas — Sprint 3, sección 6](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3) |
| Objetivos táctiles de 48 dp | Constante `MinTouchTarget = 48.dp` y aserciones `assertHeightIsAtLeast(48.dp)` en `AccessibilitySemanticsTest` ([PR #105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105)) | [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3) |

## Desempeño

| Revisión | Resultado | Detalle |
|---|---|---|
| Perfilamiento de las 8 HU en API 22, 29 y 37 (antes y después del Sprint 3, 3 rondas, mediana) | Sin fugas de memoria ni regresiones: las diferencias de memoria, CPU y arranque caen dentro del ruido de 3 rondas en emulador. La hipótesis más probable para un aumento de memoria, y la única con evidencia directa, es la portada de Wikimedia, que ahora se decodifica (DEF-07) | [Reporte de Perfilamiento — Sprint 3](./Reporte-de-Perfilamiento-%E2%80%94-Sprint-3) |

## Defectos del sprint

Los 7 defectos siguientes quedan abiertos como pendientes; ninguno es bloqueante ni de severidad alta.

| Issue | Defecto | Severidad | Encontrado por |
|---|---|---|---|
| [#108 DEF-08](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/108) | TalkBack no anuncia el error de duración en Asociar track | Media | TalkBack |
| [#109 DEF-09](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/109) | Solo se anuncia el primer error de validación | Media | TalkBack |
| [#110 DEF-10](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/110) | Los selectores de Crear álbum se leen como campo de texto | Media | TalkBack |
| [#111](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/111) | Mejoras menores de lectura con TalkBack | Baja | TalkBack |
| [#114 DEF-11](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/114) | Cierre con un tipo de artista inválido en la ruta (solo APK debug) | Baja | Exploratorias |
| [#115 DEF-12](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/115) | Álbum sin artista si la app se cierra justo después de Guardar | Media/baja | Exploratorias |
| [#116 DEF-13](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/116) | El formulario Crear álbum se pierde si Android cierra la app | Baja/media | Exploratorias |

Corregidos durante el sprint: la barra inferior que partía «Coleccionistas» con fuente al 200 % ([#104](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/104), [PR #113](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/113)) y las imágenes de Wikimedia que respondían 403 ([#83](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/83), DEF-07) y los hallazgos del Accessibility Scanner («Ver detalles» oculto a TalkBack y descripciones repetidas; [#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117), T45, [PR #118](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/118) y [PR #119](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/119)).
