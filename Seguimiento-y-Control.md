# Seguimiento y Control

Evidencias de seguimiento organizadas por sprint.

- [Equipo y Reglas de Trabajo](#equipo-y-reglas-de-trabajo)
- [Tablero y Repositorio](#tablero-y-repositorio)
- [Inception](#inception-semanas-1-y-2)
- [Sprint 1](#sprint-1)
- [Sprint 2](#sprint-2)
- [Sprint 3](#sprint-3)

---

# Equipo y Reglas de Trabajo

> **Estado: PROPUESTA.** Las reglas deben ser leídas y aceptadas por los cuatro integrantes en la reunión del lunes. Una vez aprobadas, quitar esta nota y registrar la fecha en el acta.

## Integrantes

| Nombres | Usuario GitHub | Rol |
|---------|----------------|-----|
| Antonio José De Lavalle Ospino | AJDeLavalle | Product Owner |
| Diego Felipe Montoya Carpintero | diegomontoca | Developer |
| Juan Diego Trujillo Montoya | juan-trumo | Developer |
| Leonardo Augusto Mora Salazar | Augustomoras | Scrum Master |

## Franjas de reunión

| Día | Hora (Colombia, UTC-5) | Obligatoria | Propósito |
|-----|------------------------|-------------|-----------|
| **Lunes** | **7:00 PM** (mín. 1 hora) | **Sí, los 4 integrantes siempre** | Planeación semanal, revisión de avance, reparto de tareas |
| Viernes | 7:00 PM | Sí | Seguimiento, bloqueos, preparación de la entrega del domingo |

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

---

# Tablero y Repositorio

## Tablero (GitHub Projects)

Columnas mínimas exigidas: **TO-DO · Diseño · Implementación · Integración · Pruebas · Done**.

Enlace al tablero: [GitHub Projects](https://github.com/users/AJDeLavalle/projects/1/views/1)

## Milestones

| Milestone | Fecha de cierre (domingo 11:59 p. m. GMT-5) |
|-----------|----------------------------------------------|
| Sprint 1 | — |
| Sprint 2 | 15-nov-2026 |
| Sprint 3 | 28-nov-2026 |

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
| 1 | Repositorio público en GitHub | [App-Vinilos-movil](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| 2 | Backlog / Planeación de producto e iteración | [Requerimientos](./Requerimientos) |
| 3 | Diseño UX/UI (wireframe navegable) | [Requerimientos](./Requerimientos#diseño-uxui) |
| 4 | Retrospectiva | [Retrospectiva Sprint 0](./Retrospectiva-Sprint-No.-0--%E2%80%90-Inception) |

## Evidencia de reuniones

| Semana | Fecha | Evidencia (acta) |
|--------|-------|------------------|
| 1 | 06-oct-2026 | [Acta 01](https://github.com/user-attachments/files/33587254/Acta_01_2026-10-06.pdf) |
| 1 | 09-oct-2026 | [Acta 02](https://github.com/user-attachments/files/33587257/Acta_02_2026-10-09.pdf) |
| 2 | 12-oct-2026 | [Acta 03](https://github.com/user-attachments/files/33587259/Acta_03_2026-10-12.pdf) |
| 2 | 16-oct-2026 | [Acta 04](https://github.com/user-attachments/files/33587265/Acta_04_2026-10-16.pdf) |

Todas las actas del Sprint 0 en un solo documento: [Evidencia de reuniones — semanas 1 y 2](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_1_y_2.pdf).

## Retrospectiva Inception

Acta y análisis en [Retrospectiva Sprint No. 0](./Retrospectiva-Sprint-No.-0--%E2%80%90-Inception) · [acta (PDF)](https://github.com/user-attachments/files/33910530/Acta.Retrospectiva.Sprint.No.0.pdf).

---

# Sprint 1

**Milestone:** Sprint 1
**HU comprometidas:** HU01, HU02 (6 puntos). Planeación en [Requerimientos](./Requerimientos).

## Entregables
- [x] Estrategia de pruebas — [Sprint No. 1, sección 6](./Sprint-No.1-%E2%80%90-Iteraci%C3%B3n-No.-1-de-Desarrollo#6-estrategia-de-pruebas)
- [x] Documento de arquitectura — [Arquitectura del Sistema](./Arquitectura-del-Sistema)
- [x] Inventario y scripts Espresso — [Sprint No. 1, sección 7](./Sprint-No.1-%E2%80%90-Iteraci%C3%B3n-No.-1-de-Desarrollo#7-inventario-de-pruebas)
- [x] Reporte de defectos — [Sprint No. 1, sección 8](./Sprint-No.1-%E2%80%90-Iteraci%C3%B3n-No.-1-de-Desarrollo#8-reporte-de-defectos)
- [x] APK — [Release v1.2-sprint1](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.2-sprint1)
- [x] README del repositorio — [README](https://github.com/AJDeLavalle/App-Vinilos-movil/blob/main/README.md)

## Dailies / reuniones
| Fecha | Evidencia |
|-------|-----------|
| Lunes 19-oct-2026 | [Acta de retrospectiva del Inception y planeación del Sprint 1](https://github.com/user-attachments/files/33910530/Acta.Retrospectiva.Sprint.No.0.pdf) · [página](./Retrospectiva-Sprint-No.-0--%E2%80%90-Inception) |
| Viernes 23-oct-2026 | [Acta de reunión No. 2](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_02_2026-10-23.pdf) |
| Lunes 26-oct-2026 | [Acta de reunión No. 3](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_03_2026-10-26.pdf) |
| Viernes 30-oct-2026 | [Acta de reunión No. 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_04_2026-10-30.pdf) |

Todas las actas del Sprint 1 en un solo documento: [Evidencia de reuniones — semanas 3 y 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_3_y_4.pdf).

## Retrospectiva
[Retrospectiva del Sprint 1](./Retrospectiva-del-Sprint-1-%E2%80%94-Iteraci%C3%B3n-No.-1)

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

Todas las actas del Sprint 2 en un solo documento: [Evidencia de reuniones — semanas 5 y 6](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_5_y_6.pdf).

## Retrospectiva
[Retrospectiva del Sprint 2](./Retrospectiva-del-Sprint-2-%E2%80%94-Iteraci%C3%B3n-No.-2)

---

# Sprint 3

**Milestone:** Sprint 3 · **Cierre:** 28-nov-2026, 11:59 p. m. GMT-5
**Capacidad comprometida:** 15 SP (cierre de HU05, HU06 y HU08, pruebas de reconocimiento, accesibilidad y desempeño) — **acumulado obligatorio: 8 HU**. Detalle en el [Plan del Sprint 3](./Sprint-No.-3-%E2%80%94-Iteraci%C3%B3n-No.-3-de-Desarrollo).

## Entregables
- [x] Estrategia de pruebas — [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3)
- [x] Documento de arquitectura final — [Arquitectura del Sistema](./Arquitectura-del-Sistema)
- [x] Inventario, scripts Espresso, reporte de defectos — [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3)
- [x] Pruebas de reconocimiento aleatorias y exploración sistemática — [Monkey](./Resultados-de-Monkey-%E2%80%94-Sprint-3) · [Robo](./Resultados-de-Robo-%E2%80%94-Sprint-3) · [Exploratorias](./Pruebas-Exploratorias-%E2%80%94-Sprint-3)
- [x] Revisión de accesibilidad — [Recorrido con TalkBack](./Recorrido-con-TalkBack-%E2%80%94-Sprint-3) · [Accessibility Scanner](./Accessibility-Scanner-%E2%80%94-Sprint-3) · [Chequeos automáticos](./Chequeos-Automaticos-de-Accesibilidad-%E2%80%94-Sprint-3)
- [x] Reporte de accesibilidad — [Reporte de Accesibilidad — Sprint 3](./Reporte-de-Accesibilidad-%E2%80%94-Sprint-3)
- [x] Reporte de perfilamiento del Sprint 3 — [Reporte de Perfilamiento — Sprint 3](./Reporte-de-Perfilamiento-%E2%80%94-Sprint-3)
- [x] APK final — [Release v3.0-sprint3](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v3.0-sprint3) (avance: [v3.0-sprint3-avance](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v3.0-sprint3-avance))

## Dailies / reuniones
| Semana | Fecha | Evidencia |
|--------|-------|-----------|
| 7 | 17-nov-2026 | [Acta No. 1](https://github.com/user-attachments/files/35251584/Acta_01_2026-11-17.pdf) |
| 7 | 20-nov-2026 | [Acta No. 2](https://github.com/user-attachments/files/35251593/Acta_02_2026-11-20.pdf) |
| 8 | 24-nov-2026 | [Acta No. 3](https://github.com/user-attachments/files/35437817/Acta_03_2026-11-24.pdf) |
| 8 | 26-nov-2026 | [Acta No. 4](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S3_04_2026-11-26.pdf) |

Todas las actas del Sprint 3 en un solo documento: [Evidencia de reuniones — semanas 7 y 8](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_7_y_8.pdf).

## Retrospectiva
Pendiente: se registra después del cierre del sprint.
