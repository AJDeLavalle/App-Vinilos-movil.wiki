<html>
<body>
<!--StartFragment--><html><head></head><body><h1>Seguimiento y Control</h1>
<p>Evidencias de seguimiento organizadas por sprint.</p>
<ul>
<li><a href="#">Equipo y Reglas de Trabajo</a></li>
<li><a href="#">Tablero y Repositorio</a></li>
<li><a href="#">Inception</a></li>
<li><a href="#">Sprint 1</a></li>
<li><a href="#">Sprint 2</a></li>
<li><a href="#">Sprint 3</a></li>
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

- [[Equipo y Reglas de Trabajo](#)](#equipo-y-reglas-de-trabajo)
- [[Tablero y Repositorio](#)](#tablero-y-repositorio)
- [[Inception](#)](#inception-semanas-1-y-2)
- [[Sprint 1](#)](#sprint-1)
- [[Sprint 2](#)](#sprint-2)
- [[Sprint 3](#)](#sprint-3)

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
| Lunes 19-oct-2026 | [Acta de retrospectiva del Inception y planeación del Sprint 1](https://github.com/user-attachments/files/33910530/Acta.Retrospectiva.Sprint.No.0.pdf) · [página](./Retrospectiva-Sprint-No.-0--%E2%80%90-Inception) |
| Viernes 23-oct-2026 | [Acta de reunión No. 2](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_02_2026-10-23.pdf) |
| Lunes 26-oct-2026 | [Acta de reunión No. 3](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_03_2026-10-26.pdf) |
| Viernes 30-oct-2026 | [Acta de reunión No. 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_04_2026-10-30.pdf) |

Todas las actas del Sprint 1 en un solo documento: [Evidencia de reuniones — semanas 3 y 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_3_y_4.pdf).

## Retrospectiva
<enlace o resumen>

---

# Sprint 2

**Milestone:** Sprint 2 · **Cierre:** 15-nov-2026, domingo 11:59 p. m. GMT-5
**HU comprometidas:** HU03, HU04, HU07 (10 puntos) — **acumulado obligatorio: 5 HU**. Se adelantaron HU05, HU06 y HU08 del Sprint 3.

## Entregables
- [x] Estrategia de pruebas — [Estrategia de Pruebas — Sprint 2](./Estrategia-de-Pruebas-—-Sprint-2)
- [x] Documento de arquitectura actualizado — [Arquitectura del Sistema](./Arquitectura-del-Sistema)
- [x] Inventario, scripts Espresso, reporte de defectos — [Sprint No. 2](./Sprint-No.2-‐-Iteración-No.-2-de-Desarrollo)
- [x] Análisis de desempeño — [Micro‐optimizaciones](./Micro‐optimizaciones-—-Sprint-2) y [Reporte de Perfilamiento](./Reporte-de-Perfilamiento-—-Sprint-2)
- [x] APK — [Release v2.0-sprint2](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2)

## Dailies / reuniones
| Fecha | Evidencia |
|-------|-----------|
| 03-nov-2026 | [Acta No. 1](https://github.com/user-attachments/files/34506324/ACTA.DE.REUNION.NUMERO.1.SPRINT.2.pdf) |
| 06-nov-2026 | [Acta No. 2](https://github.com/user-attachments/files/34506345/ACTA.DE.REUNION.NUMERO.2.SPRINT.2.pdf) |
| 10-nov-2026 | [Acta No. 3](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S2_03_2026-11-10.pdf) |
| 14-nov-2026 | [Acta No. 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S2_04_2026-11-14.pdf) |

## Retrospectiva
Se entrega al inicio de la iteración 3, según el enunciado del curso.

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
| 17-nov-2026 | [Acta No. 1](https://github.com/user-attachments/files/35251584/Acta_01_2026-11-17.pdf) |
| 20-nov-2026 | [Acta No. 2](https://github.com/user-attachments/files/35251593/Acta_02_2026-11-20.pdf) |
| 24-nov-2026 | [Acta No. 3](https://github.com/user-attachments/files/35437817/Acta_03_2026-11-24.pdf) |
| 26-nov-2026 | [Acta No. 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S3_04_2026-11-26.pdf) |

## Retrospectiva
<enlace o resumen>