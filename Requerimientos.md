<html>
<body>
<!--StartFragment--><html><head></head><body><h1>Requerimientos</h1>
<p>Historias de usuario, backlog, mockups y prototipos, organizados por sprint.</p>
<ul>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#backlog-de-producto">Backlog de Producto</a></li>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#dise%C3%B1o-uxui">Diseño UX/UI</a></li>
</ul>
<hr>
<h1>Backlog de Producto</h1>
<blockquote>
<p><strong>Estado: PROPUESTA del Product Owner.</strong> Los puntos y la asignación deben validarse con el equipo en la reunión del lunes (Planning Poker). Verificar los endpoints contra la carpeta <code>collections/</code> de <a href="https://github.com/TheSoftwareDesignLab/BackVynils">BackVynils</a>.</p>
</blockquote>
<h2>1. Historias de usuario del MVP (HU01–HU08)</h2>

Id | Historia | Rol | Puntos | Sprint
-- | -- | -- | -- | --
HU01 | Consultar catálogo de álbumes | Visitante | 3 | 1
HU02 | Consultar la información detallada de un álbum | Visitante | 3 | 1
HU03 | Consultar el listado de artistas | Visitante | 2 | 2
HU04 | Consultar la información detallada de un artista | Visitante | 3 | 2
HU07 | Crear un álbum | Coleccionista | 5 | 2
HU05 | Consultar listado de coleccionistas | Visitante | 2 | 3
HU06 | Consultar la información detallada de coleccionista | Visitante | 3 | 3
HU08 | Asociar tracks con un álbum | Coleccionista | 5 | 3
  | Total |   | 26 |  

</body></html><!--EndFragment-->
</body>
</html># Requerimientos

Historias de usuario, backlog, mockups y prototipos, organizados por sprint.

- [[Backlog de Producto](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#backlog-de-producto)](#backlog-de-producto)
- [[Diseño UX/UI](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#dise%C3%B1o-uxui)](#diseño-uxui)

---

# Backlog de Producto

> **Estado: PROPUESTA del Product Owner.** Los puntos y la asignación deben validarse con el equipo en la reunión del lunes (Planning Poker). Verificar los endpoints contra la carpeta `collections/` de [[BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils)](https://github.com/TheSoftwareDesignLab/BackVynils).

## 1. Historias de usuario del MVP (HU01–HU08)

| Id | Historia | Rol | Puntos | Sprint |
|----|----------|-----|:------:|:------:|
| HU01 | Consultar catálogo de álbumes | Visitante | 3 | 1 |
| HU02 | Consultar la información detallada de un álbum | Visitante | 3 | 1 |
| HU03 | Consultar el listado de artistas | Visitante | 2 | 2 |
| HU04 | Consultar la información detallada de un artista | Visitante | 3 | 2 |
| HU07 | Crear un álbum | Coleccionista | 5 | 2 |
| HU05 | Consultar listado de coleccionistas | Visitante | 2 | 3 |
| HU06 | Consultar la información detallada de coleccionista | Visitante | 3 | 3 |
| HU08 | Asociar tracks con un álbum | Coleccionista | 5 | 3 |
| | **Total** | | **26** | |

Escala de puntos: Fibonacci (1, 2, 3, 5, 8). Una HU de lectura con lista + detalle ≈ 3; una HU con formulario y escritura contra la API ≈ 5.

## 2. Plan por sprint

| Sprint | HU | Puntos | Acumulado de HU | Meta |
|--------|----|:------:|:---------------:|------|
| 1 | HU01, HU02 | 6 | 2 | Esqueleto de la app (navegación, capa de red, arquitectura) + catálogo y detalle de álbum |
| 2 | HU03, HU04, HU07 | 10 | **5** (obligatorio) | Artistas + primera HU de escritura (crear álbum) |
| 3 | HU05, HU06, HU08 | 10 | **8** (obligatorio) | Coleccionistas + asociar tracks; APK final, pruebas exploratorias y accesibilidad |

**Por qué este reparto:** el Sprint 1 pesa menos en puntos porque absorbe el costo de montar el proyecto, la arquitectura y la primera estrategia de pruebas. HU07 se adelanta al Sprint 2 porque HU08 depende de que ya exista la creación de álbumes. Esto cumple la regla del enunciado: 5 HU al cierre del Sprint 2 y 8 al cierre del Sprint 3.

## 3. Tareas por historia

Cada tarea se crea como *issue*, con el *milestone* del sprint y la *label* de su tipo. Columnas del tablero: TO-DO · Diseño · Implementación · Integración · Pruebas · Done.

Responsables (propuesta): **AJ** = AJDeLavalle · **DM** = diegomotoca · **JT** = juan-trimo · **LM** = Augustomoras.

### Sprint 1

| Tarea | HU | Tipo | Resp. |
|-------|----|------|:-----:|
| T01 Crear proyecto Android (Kotlin), estructura de paquetes y dependencias | Base | Implementación | LM |
| T02 Configurar capa de red (cliente HTTP + parseo JSON) y URL base del backend | Base | Implementación | DM |
| T03 Navegación base (barra inferior / navegación entre fragments) | Base | Implementación | JT |
| T04 Documento de arquitectura (wiki) | Base | Diseño | AJ |
| T05 Estrategia de pruebas Sprint 1 (wiki) | Base | Pruebas | LM |
| T06 Diseño final de pantallas de catálogo y detalle de álbum | HU01/02 | Diseño | AJ |
| T07 Modelo, repositorio y ViewModel de álbumes | HU01 | Implementación | DM |
| T08 Pantalla de catálogo (lista con portada, nombre, artista) | HU01 | Implementación | JT |
| T09 Pantalla de detalle de álbum (info, tracks, comentarios) | HU02 | Implementación | AJ |
| T10 Integrar catálogo → detalle y manejo de errores/carga | HU01/02 | Integración | DM |
| T11 Pruebas Espresso HU01 y HU02 + reporte de defectos | HU01/02 | Pruebas | LM, JT |
| T12 APK Sprint 1 + README con instrucciones de setup | Base | Integración | LM |

### Sprint 2

| Tarea | HU | Tipo | Resp. |
|-------|----|------|:-----:|
| T13 Modelo, repositorio y ViewModel de artistas | HU03/04 | Implementación | DM |
| T14 Pantalla de listado de artistas | HU03 | Implementación | JT |
| T15 Pantalla de detalle de artista (álbumes, premios) | HU04 | Implementación | AJ |
| T16 Diseño del formulario de crear álbum (validaciones) | HU07 | Diseño | AJ |
| T17 Formulario de crear álbum (UI + validación) | HU07 | Implementación | LM |
| T18 Envío del álbum a la API (POST) y refresco del catálogo | HU07 | Integración | DM |
| T19 Pruebas Espresso HU03, HU04, HU07 | HU03/04/07 | Pruebas | JT, LM |
| T20 Análisis de desempeño (primera medición) | Transversal | Pruebas | AJ |
| T21 Estrategia de pruebas Sprint 2 + APK + documento de arquitectura actualizado | Transversal | Integración | LM |

### Sprint 3

| Tarea | HU | Tipo | Resp. |
|-------|----|------|:-----:|
| T22 Modelo, repositorio y ViewModel de coleccionistas | HU05/06 | Implementación | JT |
| T23 Pantalla de listado de coleccionistas | HU05 | Implementación | DM |
| T24 Pantalla de detalle de coleccionista (gustos, álbumes) | HU06 | Implementación | AJ |
| T25 Diseño y formulario de asociar tracks a un álbum | HU08 | Diseño/Impl. | LM |
| T26 Envío de tracks a la API y actualización del detalle del álbum | HU08 | Integración | DM |
| T27 Pruebas Espresso HU05, HU06, HU08 | HU05/06/08 | Pruebas | JT, LM |
| T28 Pruebas de reconocimiento aleatorias y exploración sistemática | Transversal | Pruebas | AJ |
| T29 Revisión de accesibilidad | Transversal | Pruebas | JT |
| T30 Análisis de desempeño final + APK final + documentación | Transversal | Integración | LM |

### Carga por integrante (propuesta, número de tareas)

| Integrante | S1 | S2 | S3 |
|------------|:--:|:--:|:--:|
| AJ | 4 | 3 | 3 |
| DM | 4 | 2 | 3 |
| JT | 3 | 3 | 3 |
| LM | 4 | 3 | 3 |

> Rebalancear en la reunión: el número de tareas no equivale a esfuerzo (T18 o T26 pesan más que T14).

## 4. Reglas de negocio

Se registran aquí a medida que se descubren al integrar con la API (validaciones del formulario de álbum, campos obligatorios, formatos de fecha).

---

# Diseño UX/UI

**Prototipo navegable (wireframe de media fidelidad):** <enlace a Figma / Adobe XD / Marvel — OBLIGATORIO antes de la entrega>

> Esta sección es la especificación que soporta el prototipo. El prototipo en sí debe existir y ser navegable: la rúbrica da 40 de 100 puntos al diseño (20 por cubrir las 8 HU con ventanas, componentes y transiciones, 20 por calidad wireframe navegable).

## 1. Inventario de pantallas

| Id | Pantalla | HU | Componentes principales |
|----|----------|----|--------------------------|
| P01 | Catálogo de álbumes | HU01 | Barra superior, lista/grilla de tarjetas (portada, nombre, artista), estado de carga y error, botón flotante "+" (colaborador) |
| P02 | Detalle de álbum | HU02 | Portada, nombre, fecha, género, discográfica, descripción, lista de tracks, comentarios, botón "Agregar track" |
| P03 | Listado de artistas | HU03 | Lista con foto y nombre, tabs músicos/bandas (si aplica) |
| P04 | Detalle de artista | HU04 | Foto, descripción, álbumes, premios |
| P05 | Listado de coleccionistas | HU05 | Lista con nombre y contacto |
| P06 | Detalle de coleccionista | HU06 | Datos, artistas favoritos, álbumes que posee |
| P07 | Crear álbum | HU07 | Formulario (nombre, portada, fecha, descripción, género, discográfica), botón guardar, validaciones |
| P08 | Asociar track a álbum | HU08 | Formulario (nombre, duración), botón guardar, confirmación |
| P00 | Navegación principal | Todas | Barra inferior: Álbumes · Artistas · Coleccionistas |

## 2. Mapa de navegación y transiciones

```
Barra inferior (P00)
 ├── Álbumes ──> P01 Catálogo ──tap tarjeta──> P02 Detalle ──"Agregar track"──> P08 ──guardar──> P02
 │                  └──botón "+"──> P07 Crear álbum ──guardar──> P01
 ├── Artistas ──> P03 Listado ──tap──> P04 Detalle ──tap álbum──> P02
 └── Coleccionistas ──> P05 Listado ──tap──> P06 Detalle ──tap álbum──> P02
```

| Origen | Acción | Destino | Transición |
|--------|--------|---------|------------|
| P01 | Tap en tarjeta | P02 | Deslizamiento lateral |
| P01 | Tap en "+" | P07 | Deslizamiento hacia arriba |
| P07 | Guardar válido | P01 | Cierra y muestra mensaje de éxito |
| P07 | Guardar inválido | P07 | Marca de error por campo |
| P02 | Tap en "Agregar track" | P08 | Deslizamiento hacia arriba |
| P08 | Guardar | P02 | Cierra y refresca lista de tracks |
| P03 | Tap en artista | P04 | Deslizamiento lateral |
| P05 | Tap en coleccionista | P06 | Deslizamiento lateral |
| Cualquiera | Atrás | Anterior | Estándar de Android |

## 3. Estados que el prototipo debe mostrar

- Cargando (indicador de progreso).
- Lista vacía.
- Error de red con botón "Reintentar".
- Formulario con campos inválidos.

## 4. Lineamientos

- Material Design (referencia del enunciado: dribbble "material design" y "mobile app").
- Tamaño mínimo táctil 48 dp, contraste suficiente (insumo para la revisión de accesibilidad del Sprint 3).
- Textos en español.

## 5. Control de versiones del diseño

| Versión | Fecha | Cambio | Autor |
|---------|-------|--------|-------|
| v0.1 | <fecha> | Primer wireframe | |
| v1.0 | <fecha> | Ajustes tras comentarios del equipo Uniandes | |