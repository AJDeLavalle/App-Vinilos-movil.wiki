<html>
<body>
<!--StartFragment--><html><head></head><body><h1>Seguimiento y Control</h1>
<p>Evidencias de seguimiento organizadas por sprint.</p>
<ul>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#equipo-y-reglas-de-trabajo">Equipo y Reglas de Trabajo</a></li>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#tablero-y-repositorio">Tablero y Repositorio</a></li>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#inception-semanas-1-y-2">Inception</a></li>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#sprint-1">Sprint 1</a></li>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#sprint-2">Sprint 2</a></li>
<li><a href="https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#sprint-3">Sprint 3</a></li>
</ul>
<hr>
<h1>Equipo y Reglas de Trabajo</h1>
<blockquote>
<p><strong>Estado: PROPUESTA.</strong> Las reglas deben ser leídas y aceptadas por los cuatro integrantes en la reunión del lunes. Una vez aprobadas, quitar esta nota y registrar la fecha en el acta.</p>
</blockquote>
<h2>Integrantes</h2>

Nombres | Usuario GitHub | Rol
-- | -- | --
Antonio José De Lavalle Ospino | AJDeLavalle | Product Owner
Diego Felipe Montoya Carpintero | diegomotoca | Developer
Juan Diego Trujillo Montoya | juan-trimo | Developer
Leonardo Augusto Mora Salazar | Augustomoras | Scrum Master


<h2>Retrospectiva</h2>
&lt;enlace o resumen&gt;</body></html><!--EndFragment-->
</body>
</html># Seguimiento y Control

Evidencias de seguimiento organizadas por sprint.

- [[Equipo y Reglas de Trabajo](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#equipo-y-reglas-de-trabajo)](#equipo-y-reglas-de-trabajo)
- [[Tablero y Repositorio](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#tablero-y-repositorio)](#tablero-y-repositorio)
- [[Inception](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#inception-semanas-1-y-2)](#inception-semanas-1-y-2)
- [[Sprint 1](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#sprint-1)](#sprint-1)
- [[Sprint 2](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#sprint-2)](#sprint-2)
- [[Sprint 3](https://claude.ai/chat/33c796fd-9bf8-487e-8126-24dd9979bab5#sprint-3)](#sprint-3)

---

# Equipo y Reglas de Trabajo

> **Estado: PROPUESTA.** Las reglas deben ser leídas y aceptadas por los cuatro integrantes en la reunión del lunes. Una vez aprobadas, quitar esta nota y registrar la fecha en el acta.

## Integrantes

| Nombres | Usuario GitHub | Rol |
|---------|----------------|-----|
| Antonio José De Lavalle Ospino | AJDeLavalle | Product Owner |
| Diego Felipe Montoya Carpintero | diegomotoca | Developer |
| Juan Diego Trujillo Montoya | juan-trimo | Developer |
| Leonardo Augusto Mora Salazar | Augustomoras | Scrum Master |

## Franjas de reunión

| Día | Hora (Colombia, UTC-5) | Obligatoria | Propósito |
|-----|------------------------|-------------|-----------|
| **Lunes** | **7:00 PM** (mín. 1 hora) | **Sí, los 4 integrantes siempre** | Planeación semanal, revisión de avance, reparto de tareas |
| Viernes | 7:00 PM | Sí | Seguimiento, bloqueos, preparación de la entrega del domingo |

Canal de comunicación diaria: <WhatsApp / Discord / Teams>.
Herramienta de reunión: <Meet / Teams / Zoom>.

## Reglas de trabajo (propuesta)

1. **Asistencia:** puntualidad en la franja del lunes. Si alguien no puede asistir, avisa con 24 horas de anticipación y deja por escrito su avance y bloqueos.
2. **Acta:** el Scrum Master registra cada reunión (fecha, asistentes, decisiones, tareas asignadas) en esta wiki.
3. **Tareas:** toda tarea es un *issue* con *milestone*, *label* y responsable. No se trabaja nada que no esté en el tablero.
4. **Ramas y PR:** GitFlow (`main`/releases, `develop`, `feature/*`). Los *pull requests* a `develop` los aprueba al menos otro integrante, luego de revisar el código y ejecutar pruebas locales. Se integra con *squash and merge*.
5. **Definición de Done:** código integrado en `develop` + pruebas pasando + criterios de aceptación de la HU cumplidos + issue movido a *Done*.
6. **Bloqueos:** un bloqueo de más de 24 horas se comunica en el canal del equipo; no se espera a la siguiente reunión.
7. **Carga equilibrada:** la distribución se hace por complejidad y tiempo estimado, no solo por número de tareas.
8. **Conflictos:** se tratan primero entre las personas involucradas; si no se resuelven, se llevan a la reunión del lunes.
9. **Coevaluación:** al cierre de cada iteración cada integrante evalúa compromiso, comunicación, solidaridad, ética y uso de herramientas.

## Contrato del equipo

Enlace al contrato firmado (actividad "Registro de equipos y contrato"): <enlace>

---

# Tablero y Repositorio

## Tablero (GitHub Projects)

Columnas mínimas exigidas: **TO-DO · Diseño · Implementación · Integración · Pruebas · Done**.

Enlace al tablero: <enlace al proyecto en GitHub>

## Milestones

| Milestone | Fecha de cierre (domingo 11:59 p. m. GMT-5) |
|-----------|----------------------------------------------|
| Sprint 1 | <dd-mmm-2026> |
| Sprint 2 | <dd-mmm-2026> |
| Sprint 3 | <dd-mmm-2026> |

## Labels propuestas

`HU01` … `HU08` · `diseño` · `implementación` · `integración` · `pruebas` · `documentación` · `bug` · `transversal`

## GitFlow

| Rama | Uso |
|------|-----|
| `main` | Releases. Solo se llega aquí con pruebas completas en distintas versiones de Android/API |
| `develop` | Integración |
| `feature/Txx-descripcion` | Una por tarea |

- Los *pull requests* a `develop` requieren aprobación de otro integrante tras revisión de código y pruebas locales.
- Modalidad de integración: *squash and merge*.
- Convención de commits: `HUxx: mensaje corto` o `Txx: mensaje corto`.

## Entregables por iteración (checklist)

- [ ] Estrategia de pruebas
- [ ] Artefactos de pruebas (inventario, scripts Espresso, reportes de defectos)
- [ ] Enlace al repositorio
- [ ] APK listo para instalar
- [ ] README con dependencias y setup
- [ ] Documentos de diseño/arquitectura en la wiki, organizados por sprint

---

# Inception (semanas 1 y 2)

Sprint inicial de planeación y diseño de la app móvil **Vinilos**. Objetivos: (i) planear los sprints de desarrollo y (ii) tener una primera versión del diseño UX/UI.

## Productos de la iteración

| # | Producto | Dónde está |
|---|----------|------------|
| 1 | Repositorio público en GitHub | [[App-Vinilos-movil](https://github.com/AJDeLavalle/App-Vinilos-movil)](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| 2 | Backlog / Planeación de producto e iteración | Página Requerimientos |
| 3 | Diseño UX/UI (wireframe navegable) | Página Requerimientos |
| 4 | Retrospectiva | Al final de esta sección |

## Evidencia de reuniones

| Semana | Fecha | Evidencia (acta / video) |
|--------|-------|---------------------------|
| 1 | <dd-mmm-2026> | <enlace al acta o grabación> |
| 2 | <dd-mmm-2026> | <enlace al acta o grabación> |

## Retrospectiva Inception

**Fecha:** <dd-mmm-2026> · **Asistentes:** <los 4 integrantes>

| ¿Qué salió bien? | ¿Qué salió mal? | ¿Qué vamos a mejorar? |
|------------------|-----------------|------------------------|
| | | |

| Acción | Responsable | Para cuándo |
|--------|-------------|-------------|
| | | |

Comentarios del equipo Uniandes y cómo se atendieron:

| Comentario | Cómo se atendió | Enlace al cambio |
|------------|-----------------|------------------|
| | | |

---

# Sprint 1

**Milestone:** Sprint 1 · **Cierre:** <dd-mmm-2026, domingo 11:59 p. m. GMT-5>
**HU comprometidas:** HU01, HU02 (6 puntos). Planeación en la página Requerimientos.

## Entregables
- [ ] Estrategia de pruebas — <enlace>
- [ ] Documento de arquitectura — <enlace>
- [ ] Inventario y scripts Espresso — <enlace>
- [ ] Reporte de defectos — <enlace>
- [ ] APK — <enlace al release>
- [ ] README del repositorio

## Dailies / reuniones
| Fecha | Evidencia |
|-------|-----------|
| | |

## Retrospectiva
<enlace o resumen>

---

# Sprint 2

**Milestone:** Sprint 2 · **Cierre:** <dd-mmm-2026, domingo 11:59 p. m. GMT-5>
**HU comprometidas:** HU03, HU04, HU07 (10 puntos) — **acumulado obligatorio: 5 HU**

## Entregables
- [ ] Estrategia de pruebas — <enlace>
- [ ] Documento de arquitectura actualizado — <enlace>
- [ ] Inventario, scripts Espresso, reporte de defectos — <enlace>
- [ ] Análisis de desempeño — <enlace>
- [ ] APK — <enlace al release>

## Dailies / reuniones
| Fecha | Evidencia |
|-------|-----------|
| | |

## Retrospectiva
<enlace o resumen>

---

# Sprint 3

**Milestone:** Sprint 3 · **Cierre:** <dd-mmm-2026, domingo 11:59 p. m. GMT-5>
**HU comprometidas:** HU05, HU06, HU08 (10 puntos) — **acumulado obligatorio: 8 HU**

## Entregables
- [ ] Estrategia de pruebas — <enlace>
- [ ] Documento de arquitectura final — <enlace>
- [ ] Inventario, scripts Espresso, reporte de defectos — <enlace>
- [ ] Pruebas de reconocimiento aleatorias y exploración sistemática — <enlace>
- [ ] Revisión de accesibilidad — <enlace>
- [ ] Análisis de desempeño — <enlace>
- [ ] APK final — <enlace al release>

## Dailies / reuniones
| Fecha | Evidencia |
|-------|-----------|
| | |

## Retrospectiva
<enlace o resumen>