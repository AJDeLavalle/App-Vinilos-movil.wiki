Resultado de cada prueba en los tres emuladores. Volver a [Chequeos automáticos de accesibilidad](./Chequeos-Automaticos-de-Accesibilidad-—-Sprint-3).

Las cifras de esta página (66 pruebas) son de la corrida del [PR #107](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/107). La regresión final tiene 77 pruebas: ver [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).

✅ pasa · ⏭️ omitida a propósito (el canario solo corre donde ATF revisa, API ≥ 34)

| | API 37 | API 29 | API 22 |
|---|---:|---:|---:|
| **Pasan** | 66 de 66 | 65 de 66 | 65 de 66 |

## AccessibilityChecksTest (10 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `pantalla03_listadoDeArtistas_todosLosEstados` | ✅ | ✅ | ✅ |
| `pantalla07_crearAlbum_todosLosEstados` | ✅ | ✅ | ✅ |
| `pantalla01_catalogoDeAlbumes_todosLosEstados` | ✅ | ✅ | ✅ |
| `pantalla06_detalleDeColeccionista_todosLosEstados` | ✅ | ✅ | ✅ |
| `pantalla05_listadoDeColeccionistas_todosLosEstados` | ✅ | ✅ | ✅ |
| `navegacionBarraInferior_todasLasPestanas` | ✅ | ✅ | ✅ |
| `pantalla04_detalleDeArtista_todosLosEstados` | ✅ | ✅ | ✅ |
| `pantalla02_detalleDeAlbum_todosLosEstados` | ✅ | ✅ | ✅ |
| `pantalla08_asociarTrack_todosLosEstados` | ✅ | ✅ | ✅ |
| `canario_elementoInteractivoSinEtiqueta_fallaConAtf` | ✅ | ⏭️ | ⏭️ |

## AccessibilitySemanticsTest (13 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `catalogo_tituloEsEncabezado_yTarjetasUnicasConAccion` | ✅ | ✅ | ✅ |
| `artistas_tituloEsEncabezado_yTarjetasUnicasConAccion` | ✅ | ✅ | ✅ |
| `detalleDeColeccionista_enlacesMiden48dp` | ✅ | ✅ | ✅ |
| `coleccionistas_tituloEsEncabezado_yTarjetasConAccion` | ✅ | ✅ | ✅ |
| `tituloDeBarra_conFuenteAl200_noSeRecorta` | ✅ | ✅ | ✅ |
| `tarjetaDeAlbum_conFuenteAl200_noRecortaTexto` | ✅ | ✅ | ✅ |
| `asociarTrack_mientrasEnvia_anunciaGuardando_yAlbumEsEncabezado` | ✅ | ✅ | ✅ |
| `crearAlbum_errorDeEnvio_esLiveRegion` | ✅ | ✅ | ✅ |
| `detalleDeAlbum_encabezadosFilasFusionadasYEnlaceDe48dp` | ✅ | ✅ | ✅ |
| `estadoDeCarga_esLiveRegion` | ✅ | ✅ | ✅ |
| `estadoDeError_esLiveRegion_yReintentarSigueSeparado` | ✅ | ✅ | ✅ |
| `detalleDeArtista_filaDeAlbumMide48dpYTieneAccion` | ✅ | ✅ | ✅ |
| `crearAlbum_mientrasEnvia_elBotonAnunciaGuardando` | ✅ | ✅ | ✅ |

## ExampleInstrumentedTest (1 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `useAppContext` | ✅ | ✅ | ✅ |

## AlbumCatalogTest (5 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `cp04_respuestaDemorada_muestraIndicadorDeCarga` | ✅ | ✅ | ✅ |
| `cp02_sinAlbumes_muestraEstadoVacio` | ✅ | ✅ | ✅ |
| `barraInferior_pestanaColeccionistas_yRegresoAAlbumes` | ✅ | ✅ | ✅ |
| `cp03_apiInaccesible_muestraError_yReintentarCargaLaLista` | ✅ | ✅ | ✅ |
| `cp01_conAlbumes_muestraListaConNombreYArtista` | ✅ | ✅ | ✅ |

## AlbumDetailNavigationTest (5 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `detalleConErrorDeRed_muestraReintentar_yRecupera` | ✅ | ✅ | ✅ |
| `cp10_flujoCatalogoDetalleVolver_conBotonDeLaBarra` | ✅ | ✅ | ✅ |
| `cp06_botonAtrasDelSistema_regresaAlCatalogo` | ✅ | ✅ | ✅ |
| `cp05_seleccionarAlbum_muestraDetalleDelMismoAlbum` | ✅ | ✅ | ✅ |
| `cp11_detalleMuestraComentarios_oMensajeSiNoHay` | ✅ | ✅ | ✅ |

## ArtistDetailTest (5 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `cp13_bandaSinAlbumesNiPremios_muestraMensajesVacios` | ✅ | ✅ | ✅ |
| `cp15_errorDeRed_muestraReintentar_yRecupera` | ✅ | ✅ | ✅ |
| `cp12_desdeElAlbum_muestraDatosAlbumesYPremiosDelArtista` | ✅ | ✅ | ✅ |
| `cp16_seleccionarAlbumDelArtista_abreElAlbum_yAtrasRegresa` | ✅ | ✅ | ✅ |
| `cp14_artistaInexistente_informaYPermiteVolverAlAlbum` | ✅ | ✅ | ✅ |

## ArtistListTest (4 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `cp19_apiInaccesible_muestraError_yReintentarCargaLaLista` | ✅ | ✅ | ✅ |
| `cp17_conArtistas_muestraMusicosYBandas` | ✅ | ✅ | ✅ |
| `cp18_sinArtistas_muestraEstadoVacio` | ✅ | ✅ | ✅ |
| `cp20_seleccionarBanda_abreSuDetalle_yAtrasRegresaAlListado` | ✅ | ✅ | ✅ |

## AssociateTrackUiTest (6 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `cp38_desdeElDetalle_muestraElAlbumYSusTracksExistentes` | ✅ | ✅ | ✅ |
| `cp39_guardarVacio_muestraErrores_yNoEnvia` | ✅ | ✅ | ✅ |
| `cp42_falloDeRed_muestraError_yConservaLosDatos` | ✅ | ✅ | ✅ |
| `cp40_duracionInvalida_muestraError` | ✅ | ✅ | ✅ |
| `cp43_mientrasEnvia_elBotonSeDeshabilita_ySoloHayUnaSolicitud` | ✅ | ✅ | ✅ |
| `cp41_datosValidos_regresaAlDetalle_yMuestraElTrackNuevo` | ✅ | ✅ | ✅ |

## CollectorTest (7 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `cp36_desdeElDetalle_abreArtistaFavorito_yAlbumDeLaColeccion` | ✅ | ✅ | ✅ |
| `cp33_seleccionarColeccionista_muestraContactoGustosYColeccion_yAtrasRegresa` | ✅ | ✅ | ✅ |
| `cp30_conColeccionistas_muestraNombreYCantidadDeAlbumes` | ✅ | ✅ | ✅ |
| `cp34_sinGustosNiColeccion_muestraMensajesVacios` | ✅ | ✅ | ✅ |
| `cp32_apiInaccesible_muestraError_yReintentarCargaLaLista` | ✅ | ✅ | ✅ |
| `cp35_coleccionistaInexistente_informaYPermiteVolver` | ✅ | ✅ | ✅ |
| `cp31_sinColeccionistas_muestraEstadoVacio` | ✅ | ✅ | ✅ |

## CreateAlbumTest (10 pruebas)

| Prueba | API 37 | API 29 | API 22 |
|---|:-:|:-:|:-:|
| `cp25_musico_creaElAlbum_loAsocia_yApareceEnElCatalogo` | ✅ | ✅ | ✅ |
| `cp37_sinArtistas_guardarNoCierraLaApp_yReintentarLosCarga` | ✅ | ✅ | ✅ |
| `cp23_fechaFutura_muestraError` | ✅ | ✅ | ✅ |
| `cp22_fechaInexistente_muestraError` | ✅ | ✅ | ✅ |
| `cp29_mientrasEnvia_elBotonSeDeshabilita_ySoloHayUnaSolicitud` | ✅ | ✅ | ✅ |
| `cp27_falloDeRed_muestraError_yConservaLosDatos` | ✅ | ✅ | ✅ |
| `cp26_banda_asociaConElRecursoDeBandas` | ✅ | ✅ | ✅ |
| `cp24_urlSinHttp_muestraError_yAlCorregirDesaparece` | ✅ | ✅ | ✅ |
| `cp28_falloAlAsociar_reintentarNoDuplicaElAlbum` | ✅ | ✅ | ✅ |
| `cp21_guardarVacio_muestraUnErrorPorCampo_yNoEnvia` | ✅ | ✅ | ✅ |

Fuente: reportes JUnit de `connectedDebugAndroidTest` (API 37 y 29) y salida de `am instrument` (API 22). [Texto original](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/pruebas/sprint-3/accesibilidad/chequeos-automaticos-junit.txt).
