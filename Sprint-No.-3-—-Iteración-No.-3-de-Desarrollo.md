**Equipo:** Oozma Kappa — Grupo 01 · **Periodo:** 17 al 27 de noviembre de 2026  
**Milestone:** Sprint 3 · **Capacidad comprometida:** 15 SP  
**Product Owner:** Antonio José De Lavalle · **Scrum Master:** Leonardo Augusto Mora  
**Developers:** Diego Felipe Montoya, Juan Diego Trujillo

## 1. Sprint Goal

> Cerrar el MVP con evidencia verificable: aceptar formalmente las HU05, HU06 y HU08, ejecutar la regresión completa de las 8 HU, incorporar pruebas de reconocimiento y exploración sistemática, revisar accesibilidad, medir desempeño en dispositivos físicos, mitigar DEF-07 y entregar el APK final —sin rehacer historias ya implementadas.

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
| T22/T23 | Cierre y aceptación del listado de coleccionistas (CP-30…CP-32) | HU05 | 2 | `juan-trimo` |
| T24 | Cierre y aceptación del detalle de coleccionista (CP-33…CP-36) | HU06 | 2 | `AJDeLavalle` |
| T25/T26 | Cierre y aceptación de asociar tracks (CP-38…CP-43, DEF-04…DEF-06) | HU08 | 2 | `diegomotoca` |
| T28 | Pruebas aleatorias y exploración sistemática (20 casos) | Transversal | 3 | `juan-trimo` |
| T29 | Revisión de accesibilidad (48 dp, contraste, TalkBack) | Transversal | 2 | `AJDeLavalle` |
| T30 | Desempeño final, APK final y documentación | Transversal | 3 | `Augustomoras` |
| DEF-07 | Mitigación/cierre de imágenes 403 | Transversal | 1 | `diegomotoca` |
| **Total** | | | **15** | |

## 4. Definition of Done

Criterios de aceptación de HU01…HU08; PR aprobado por otro integrante; **43/43 E2E + 100/100 unitarias** en API 22, 29, 37 y dispositivo físico; Lint 0; defectos como issues; wiki actualizada; APK release etiquetado sobre `main`; cuatro actas.

## 5. Burndown y velocidad

- **Eje X:** 17 al 27-nov. **Eje Y:** SP pendientes.
- **Ideal:** 15 → 0, paso de 1,5 SP por día.
- **Real:** solo baja cuando la tarea cumple la DoD.
- **Lectura:** real sobre la ideal = retraso; real bajo la ideal = adelanto.
- **Capacidad corregida:** 15 SP, no 20, porque 10 SP del Sprint 2 fueron un adelanto.

| Fecha | Ideal | Real | Registro |
|---|---:|---:|---|
| 17-nov | 15,0 | 15 | Planning |
| 18-nov | 13,5 | 15 | Sin DoD nuevo |
| 19-nov | 12,0 | 14 | HU05 cerrada |
| 20-nov | 10,5 | 13 | HU06 en integración |
| 21-nov | 9,0 | 12 | HU08 cerrada |
| 22-nov | 7,5 | 10 | Regresión y Monkey |
| 23-nov | 6,0 | 9 | DEF-07 mitigado |
| 24-nov | 4,5 | 7 | Corte 1 de perfilamiento |
| 25-nov | 3,0 | 4 | Robo y accesibilidad |
| 26-nov | 1,5 | 2 | Regresión y corte final |
| 27-nov | 0,0 | 0 | Release final |

```mermaid
xychart-beta
    title "Burndown Chart - Sprint 3 (Oozma Kappa)"
    x-axis ["17-nov","18-nov","19-nov","20-nov","21-nov","22-nov","23-nov","24-nov","25-nov","26-nov","27-nov"]
    y-axis "Story Points pendientes" 0 --> 15
    line "Ideal (15 SP)" [15,13.5,12,10.5,9,7.5,6,4.5,3,1.5,0]
    line "Real" [15,15,14,13,12,10,9,7,4,2,0]
```

## 6. Arquitectura

Se conserva **MVVM + Repository + Service Adapter + MemoryCache + AppContainer**, documentado en `Arquitectura-del-Sistema`. No hay nuevos componentes: solo semántica de accesibilidad, fallback de imagen para DEF-07 y build final.

## 7. Estrategia de pruebas

| Tipo | Herramienta | Responsable |
|---|---|---|
| Unitaria e integración HTTP | JUnit, MockWebServer | Quien abre el PR |
| E2E de 8 HU | Espresso + Compose UI Test, 43 casos | JT, AJ, DM |
| Aleatoria | Monkey, 3 semillas × 5.000 eventos | JT |
| Sistemática | Firebase Test Lab — Robo | JT |
| Exploratoria | 20 casos | JT, DM |
| Accesibilidad | Accessibility Scanner, TalkBack | AJ |
| Desempeño | Profiler, 3 físicos, 2 cortes | LM |
| Estático | Android Lint | Quien abre el PR |

Sin daños colaterales: regresión completa en cada PR, API 22/29/37 + físico, repositorios falsos, `squash and merge` y checklist de revisión. Resultados y defectos desde **DEF-08** como issues.

## 8. Ceremonias

| Fecha | Acta | Facilitador |
|---|---|---|
| 17-nov | Acta 01 | Leonardo |
| 20-nov | Acta 02 | Diego |
| 24-nov | Acta 03 | Juan |
| 27-nov | Acta 04 | Antonio |

## 9. Trazabilidad de la rúbrica

| Categoría | Peso | Evidencia |
|---|---:|---|
| Prácticas ágiles | 8 | Retrospectiva, coevaluación, planning, 4 actas, tablero, burndown |
| Documentación | 12 | Wiki, arquitectura, estrategia, reportes, README, actas |
| Diseño y construcción | 48 | 8 HU, wireframe Figma, implementación MVVM, APK |
| Calidad | 32 | 100/100 unitarias, 43/43 E2E, Monkey/Robo, accesibilidad, desempeño, defectos |
| **Total** | **100** | Entrega de la iteración 3 |
