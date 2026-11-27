**Equipo:** Oozma Kappa — Grupo 01 · **Periodo:** 17 al 28 de noviembre de 2026  
**Milestone:** Sprint 3 · **Capacidad comprometida:** 15 SP  
**Product Owner:** Antonio José De Lavalle · **Scrum Master:** Leonardo Augusto Mora  
**Developers:** Diego Felipe Montoya, Juan Diego Trujillo

## Índice de la entrega (rúbrica)

| Elemento de la rúbrica | Dónde está |
|---|---|
| Arquitectura del sistema | [Arquitectura del Sistema](./Arquitectura-del-Sistema) |
| Estrategia de pruebas | [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3) |
| Resultados de pruebas | [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3) |
| Retrospectiva del Sprint 2 (estimación y velocidad) | [Retrospectiva del Sprint 2](./Retrospectiva-del-Sprint-2-%E2%80%94-Iteraci%C3%B3n-No.-2) |
| Micro-optimizaciones (memoria y ANR) | [Micro-optimizaciones — Sprint 2](./Micro%E2%80%90optimizaciones-%E2%80%94-Sprint-2) |
| Reporte de perfilamiento | [Reporte de Perfilamiento — Sprint 3](./Reporte-de-Perfilamiento-%E2%80%94-Sprint-3) |
| Reporte de accesibilidad | [Reporte de Accesibilidad — Sprint 3](./Reporte-de-Accesibilidad-%E2%80%94-Sprint-3) |
| Actas, semana 7 | [17-nov](https://github.com/user-attachments/files/35251584/Acta_01_2026-11-17.pdf) · [20-nov](https://github.com/user-attachments/files/35251593/Acta_02_2026-11-20.pdf) |
| Actas, semana 8 | [24-nov](https://github.com/user-attachments/files/35437817/Acta_03_2026-11-24.pdf) · [26-nov](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S3_04_2026-11-26.pdf) |

## 1. Sprint Goal

> Cerrar el MVP con evidencia verificable: aceptar formalmente las HU05, HU06 y HU08, ejecutar la regresión completa de las 8 HU, incorporar pruebas de reconocimiento y exploración sistemática, revisar accesibilidad, medir desempeño en emuladores, mitigar DEF-07 y entregar el APK final —sin rehacer historias ya implementadas.

## 2. Ajustes frente a Inception

| Tema | Inception | Ajuste del Sprint 3 | Razón |
|---|---|---|---|
| Alcance | HU05/06/08 = 10 SP | **15 SP** de cierre y calidad | Los 10 SP del Sprint 2 fueron un adelanto no repetible |
| Estado de las HU | Por implementar | Implementadas en S2; se cierra su DoD | Evita duplicar trabajo ya entregado |
| T22–T26 | Implementación | Evidencia y aceptación formal | Sus PRs y CP ya existen |
| T28 / T29 | T28 = AJ, T29 = JT | **T28 = JT, T29 = AJ** | Coincide con la estrategia y las actas |
| DEF-07 | No planeado | **1 SP explícito** | Issue #83 abierto por imágenes 403 |

## 3. Backlog comprometido

| Tarea | Descripción | HU | SP | Responsable |
|---|---|---|:--:|---|
| T22/T23 | Cierre y aceptación del listado de coleccionistas (CP-30…CP-32) | HU05 | 2 | `juan-trumo` |
| T24 | Cierre y aceptación del detalle de coleccionista (CP-33…CP-36) | HU06 | 2 | `AJDeLavalle` |
| T25/T26 | Cierre y aceptación de asociar tracks (CP-38…CP-43, DEF-04…DEF-06) | HU08 | 2 | `diegomontoca` |
| T28 | Pruebas aleatorias y exploración sistemática (20 casos) | Transversal | 3 | `juan-trumo` |
| T29 | Revisión de accesibilidad (48 dp, contraste, TalkBack) | Transversal | 2 | `AJDeLavalle` |
| T30 | Desempeño final, APK final y documentación | Transversal | 3 | `Augustomoras` |
| DEF-07 | Mitigación/cierre de imágenes 403 | Transversal | 1 | `diegomontoca` |
| **Total** | | | **15** | |

## 4. Definition of Done

Criterios de aceptación de HU01…HU08; PR aprobado por otro integrante; **77 E2E (43 base + 34 nuevas) + 105 unitarias** en los emuladores de API 22, 29 y 37 (sin dispositivo físico: no hubo teléfonos propios conectables en esta iteración); Lint 0; defectos como issues; wiki actualizada; APK release etiquetado sobre `main`; cuatro actas.

## 5. Burndown y velocidad

- **Eje X:** 17 al 27-nov. **Eje Y:** SP pendientes.
- **Ideal:** 15 → 0, paso de 1,5 SP por día.
- **Lectura:** real sobre la ideal = retraso; real bajo la ideal = adelanto.


| Fecha | Ideal | Real | Registro |
|---|---:|---:|---|
| 17-nov | 15,0 | 9 | Planning; HU05, HU06 y HU08 ya cerradas el 15-nov (adelantadas en el Sprint 2) |
| 18-nov | 13,5 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 19-nov | 12,0 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 20-nov | 10,5 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 21-nov | 9,0 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 22-nov | 7,5 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 23-nov | 6,0 | 9 | Trabajo en curso (accesibilidad, Monkey, Robo, exploratorias) |
| 24-nov | 4,5 | 9 | Trabajo en curso |
| 25-nov | 3,0 | 9 | Trabajo en curso (Robo y accesibilidad) |
| 26-nov | 1,5 | 5 | DEF-07 (#83, 1 SP) y pruebas de reconocimiento (T28, #45, 3 SP) cerradas |
| 27-nov | 0,0 | 0 | Revisión de accesibilidad (#47, 2 SP) y desempeño final con APK (#48, 3 SP) cerrados; [release v3.0-sprint3](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v3.0-sprint3) |

Real reconstruido a partir de las fechas de cierre de los issues en GitHub (hora Colombia). **Lectura:** el sprint arrancó adelantado por las HU cerradas en el Sprint 2 y el resto de los puntos se concentró al final, porque las tareas transversales se cierran como bloque.

```mermaid
xychart-beta
    title "Burndown Chart - Sprint 3 (Oozma Kappa)"
    x-axis ["17-nov","18-nov","19-nov","20-nov","21-nov","22-nov","23-nov","24-nov","25-nov","26-nov","27-nov"]
    y-axis "Story Points pendientes" 0 --> 15
    line "Ideal (15 SP)" [15,13.5,12,10.5,9,7.5,6,4.5,3,1.5,0]
    line "Real" [9,9,9,9,9,9,9,9,9,5,0]
```

## 6. Arquitectura

Se conserva **MVVM + Repository + Service Adapter + MemoryCache + AppContainer**, documentado en [Arquitectura del Sistema](./Arquitectura-del-Sistema). No hay nuevos componentes: solo semántica de accesibilidad, fallback de imagen para DEF-07 y build final.

## 7. Estrategia de pruebas

| Tipo | Herramienta | Responsable |
|---|---|---|
| Unitaria e integración HTTP | JUnit, MockWebServer | Quien abre el PR |
| E2E de 8 HU | Espresso + Compose UI Test, 77 casos (43 base + 34 nuevas) | JT, AJ, DM |
| Aleatoria | Monkey, 3 semillas × 5.000 eventos | JT |
| Sistemática | Firebase Test Lab — Robo | JT |
| Exploratoria | 20 casos, exploración asistida por agente en emulador API 29 | JT |
| Accesibilidad | Accessibility Scanner, TalkBack | AJ |
| Desempeño | Script `perfilar-hu.sh` y Perfetto, 3 emuladores, 1 corte final (sin teléfonos físicos) | LM |
| Estático | Android Lint | Quien abre el PR |

Sin daños colaterales: regresión completa en cada PR, API 22/29/37 en emuladores, repositorios falsos, `squash and merge` y checklist de revisión. Resultados y defectos desde **DEF-08** como issues. Detalle en la [Estrategia de Pruebas — Sprint 3](./Estrategia-de-Pruebas-%E2%80%94-Sprint-3) y resultados en [Resultados de Pruebas — Sprint 3](./Resultados-de-Pruebas-%E2%80%94-Sprint-3).

## 8. Ceremonias

| Semana | Fecha | Acta | Facilitador |
|---|---|---|---|
| 7 | 17-nov | [Acta 01](https://github.com/user-attachments/files/35251584/Acta_01_2026-11-17.pdf) | Leonardo |
| 7 | 20-nov | [Acta 02](https://github.com/user-attachments/files/35251593/Acta_02_2026-11-20.pdf) | Diego |
| 8 | 24-nov | [Acta 03](https://github.com/user-attachments/files/35437817/Acta_03_2026-11-24.pdf) | Juan |
| 8 | 26-nov | [Acta 04](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S3_04_2026-11-26.pdf) | Antonio |

## 9. Trazabilidad de la rúbrica

| Categoría | Peso | Evidencia |
|---|---:|---|
| Prácticas ágiles | 8 | Retrospectiva, coevaluación, planning, 4 actas, tablero, burndown |
| Documentación | 12 | Wiki, arquitectura, estrategia, reportes, README, actas |
| Diseño y construcción | 48 | 8 HU, wireframe Figma, implementación MVVM, APK |
| Calidad | 32 | 105 unitarias, 77 E2E (43 base + 34 nuevas), Monkey/Robo, accesibilidad, desempeño, defectos |
| **Total** | **100** | Entrega de la iteración 3 |
