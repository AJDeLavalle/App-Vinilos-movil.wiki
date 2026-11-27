Resumen de todas las pruebas del Sprint 3 sobre el código final de `develop` (commit `6326c89`, 26-nov), según la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3). Cada sección enlaza a su página con el detalle y la evidencia.

## Regresión automatizada (contra daños colaterales)

| Nivel | API 22 (Android 5.1, mínima) | API 29 (Android 10) | API 37 (Android 17) |
|---|---|---|---|
| Unitarias (JUnit) | 105/105 | | |
| E2E (Espresso y Compose UI Test) | **77/77** | **77/77** | **77/77** |
| Chequeos automáticos de accesibilidad (ATF) | no aplica (solo API ≥ 34) | no aplica | activos en todas las E2E |
| Android Lint (`checkAllWarnings`) | 0 issues | | |

Las 77 E2E incluyen las 43 de los sprints anteriores sin cambios en sus aserciones, más las nuevas de este sprint: accesibilidad (14 de semántica y 10 de chequeos automáticos), apertura directa de pantallas para Monkey (7) e ids para herramientas de exploración (3).

Reportes: [JUnit API 37](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/junit-api37.xml) · [salida API 29](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/instrument-api29.txt) · [salida API 22](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/instrument-api22.txt) · [Lint](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/regresion/lint.txt).

## Pruebas de reconocimiento

| Prueba | Resultado | Detalle |
|---|---|---|
| Aleatoria: Monkey (3 semillas × 5.000 eventos) | Sin crashes ni ANR; 7/8 pantallas | [Resultados de Monkey — Sprint 3](./Resultados-de-Monkey-%E2%80%94-Sprint-3) |
| Aleatoria dirigida: Monkey mejorado | Sin crashes ni ANR; 8/8 pantallas | [Resultados de Monkey — Sprint 3](./Resultados-de-Monkey-%E2%80%94-Sprint-3) |
| Exploración sistemática: Firebase Robo (3 corridas, teléfono físico Android 8.1 y virtual Android 17) | Sin crashes de la app; con guion crea un álbum y asocia tracks | [Resultados de Robo — Sprint 3](./Resultados-de-Robo-%E2%80%94-Sprint-3) |
| Exploración asistida por agente (20 casos) | 17 OK, 3 fallos | [Pruebas Exploratorias — Sprint 3](./Pruebas-Exploratorias-%E2%80%94-Sprint-3) |

## Accesibilidad

| Revisión | Resultado | Detalle |
|---|---|---|
| Chequeos automáticos (ATF) en las 8 pantallas | 0 errores; 1 falso positivo suprimido y justificado | [Chequeos automáticos de accesibilidad — Sprint 3](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3) |
| Recorrido con TalkBack de las 8 pantallas | Todo alcanzable y etiquetado; 3 hallazgos de severidad media y varios de baja | [Recorrido con TalkBack — Sprint 3](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) |
| Accessibility Scanner (antes y después de T31, teléfono físico) | De 14 a 22 sugerencias: las 8 nuevas son «Texto no expuesto: Ver detalles» en las tarjetas; se corrigen en [#117](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117) | [Accessibility Scanner — Sprint 3](./Accessibility-Scanner-%E2%80%94-Sprint-3) |

## Defectos del sprint

Todos quedan abiertos como pendientes; ninguno es bloqueante ni de severidad alta.

| Issue | Defecto | Severidad | Encontrado por |
|---|---|---|---|
| [#108 DEF-08](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/108) | TalkBack no anuncia el error de duración en Asociar track | Media | TalkBack |
| [#109 DEF-09](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/109) | Solo se anuncia el primer error de validación | Media | TalkBack |
| [#110 DEF-10](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/110) | Los selectores de Crear álbum se leen como campo de texto | Media | TalkBack |
| [#111](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/111) | Mejoras menores de lectura con TalkBack | Baja | TalkBack |
| [#114 DEF-11](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/114) | Cierre con un tipo de artista inválido en la ruta (solo APK debug) | Baja | Exploratorias |
| [#115 DEF-12](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/115) | Álbum sin artista si la app se cierra justo después de Guardar | Media/baja | Exploratorias |
| [#117 T45](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/117) | Ajustes por los hallazgos del Accessibility Scanner («Ver detalles» oculto a TalkBack y descripciones repetidas) | Baja | Accessibility Scanner |
| [#116 DEF-13](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/116) | El formulario Crear álbum se pierde si Android cierra la app | Baja/media | Exploratorias |

Corregidos durante el sprint: la barra inferior que partía «Coleccionistas» con fuente al 200 % ([#104](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/104), PR #113) y las imágenes de Wikimedia que respondían 403 ([#83](https://github.com/AJDeLavalle/App-Vinilos-movil/issues/83), DEF-07).
