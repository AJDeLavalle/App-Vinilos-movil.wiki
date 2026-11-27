# Grupo 01 · Oozma Kappa — App Vinilos Móvil

<img width="446" height="257" alt="Logo del equipo Oozma Kappa" src="https://github.com/user-attachments/assets/2d58d232-e200-4ff7-bc3c-2665e36d3fd3" />

**Curso:** MISW-4203 Ingeniería de Software para Aplicaciones Móviles · Maestría en Ingeniería de Software · Universidad de los Andes · 2026-15

**Proyecto:** App Android (Kotlin + Jetpack Compose) para consultar y gestionar un catálogo de vinilos: álbumes, artistas, coleccionistas y tracks. **Reuniones:** lunes y viernes, 7:00 p. m. (UTC-5).

---

## Equipo

| Nombres | Apellidos | Correo Uniandes | Usuario GitHub | Rol |
|---|---|---|---|---|
| Antonio José | De Lavalle Ospino | a.delavalle@uniandes.edu.co | [AJDeLavalle](https://github.com/AJDeLavalle) | Product Owner |
| Diego Felipe | Montoya Carpintero | d.montoyac@uniandes.edu.co | [diegomontoca](https://github.com/diegomontoca) | Developer |
| Juan Diego | Trujillo Montoya | jd.trujillom@uniandes.edu.co | [juan-trumo](https://github.com/juan-trumo) | Developer |
| Leonardo Augusto | Mora Salazar | l.moras2@uniandes.edu.co | [Augustomoras](https://github.com/Augustomoras) | Scrum Master |

---

## Iteración actual: Sprint 3 — accesibilidad y pruebas de reconocimiento

| Documento | Qué contiene |
|---|---|
| **[Plan del Sprint 3](./Sprint-No.-3-%E2%80%94-Iteraci%C3%B3n-No.-3-de-Desarrollo)** | Alcance, tareas y responsables de la iteración. |
| **[Estrategia de Pruebas](./Estrategia-de-Pruebas-—-Sprint-3)** | Qué se prueba, con qué técnica y herramienta, y cómo validarlo. |
| **[Resultados de Pruebas](./Resultados-de-Pruebas-—-Sprint-3)** | Resumen de unitarias, E2E en API 22/29/37, Monkey, Robo, exploratorias y accesibilidad. |
| [Pruebas Exploratorias](./Pruebas-Exploratorias-—-Sprint-3) | Exploración asistida por agente, emulador API 29, responsable JT: 20 casos, cada uno con su video. |
| [Monkey y Monkey mejorado](./Resultados-de-Monkey-—-Sprint-3) | 3 semillas por técnica y comparación de cobertura de pantallas. |
| [Robo (Firebase Test Lab)](./Resultados-de-Robo-—-Sprint-3) | 3 corridas en un dispositivo virtual (API 37) y uno físico (API 27), con video. |
| [Recorrido con TalkBack](./Recorrido-con-TalkBack-—-Sprint-3) | Las 8 HU con navegación lineal y exploración táctil, con video y respuestas del codelab. |
| [Chequeos automáticos de accesibilidad](./Chequeos-Automaticos-de-Accesibilidad-—-Sprint-3) | Accessibility Test Framework dentro de las pruebas E2E. |
| [Accessibility Scanner](./Accessibility-Scanner-—-Sprint-3) | Las 8 pantallas en un teléfono físico, antes y después de las mejoras de accesibilidad (T31, [PR #105](https://github.com/AJDeLavalle/App-Vinilos-movil/pull/105)), con capturas. |
| [Retrospectiva del Sprint 2](./Retrospectiva-del-Sprint-2-%E2%80%94-Iteraci%C3%B3n-No.-2) | Estimación y velocidad de la iteración 2, y acciones de mejora. |
| [Micro-optimizaciones — Sprint 2](./Micro%E2%80%90optimizaciones-%E2%80%94-Sprint-2) | Buenas prácticas de memoria y ANR aplicadas en el código. |
| [Reporte de Perfilamiento — Sprint 3](./Reporte-de-Perfilamiento-%E2%80%94-Sprint-3) | Desempeño de las 8 HU (se publica pronto). |
| [Reporte de Accesibilidad — Sprint 3](./Reporte-de-Accesibilidad-%E2%80%94-Sprint-3) | Buenas prácticas de accesibilidad aplicadas y su evidencia (se publica pronto). |

---

## Histórico de iteraciones

| Iteración | Enfoque | Plan | Retrospectiva | Release | Estado |
|---|---|---|---|---|---|
| **Sprint 3** | Accesibilidad, Monkey, Robo y exploratorias | [Sprint 3](./Sprint-No.-3-%E2%80%94-Iteraci%C3%B3n-No.-3-de-Desarrollo) | *(pendiente)* | [v3.0-sprint3-avance](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v3.0-sprint3-avance) · final *(pendiente)* | En curso |
| **Sprint 2** | Artistas, crear álbum, coleccionistas, tracks y desempeño | [Sprint 2](./Sprint-No.2-‐-Iteración-No.-2-de-Desarrollo) · [Estrategia de pruebas](./Estrategia-de-Pruebas-—-Sprint-2) · [Perfilamiento](./Reporte-de-Perfilamiento-—-Sprint-2) · [Micro-optimizaciones](./Micro‐optimizaciones-—-Sprint-2) | [Retrospectiva 2](./Retrospectiva-del-Sprint-2-%E2%80%94-Iteraci%C3%B3n-No.-2) | [v2.0-sprint2](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v2.0-sprint2) | Completada |
| **Sprint 1** | Catálogo y detalle de álbumes | [Sprint 1](./Sprint-No.1-‐-Iteración-No.-1-de-Desarrollo) | [Retrospectiva 1](./Retrospectiva-del-Sprint-1-%E2%80%94-Iteraci%C3%B3n-No.-1) (incluye la velocidad) | [v1.2-sprint1](https://github.com/AJDeLavalle/App-Vinilos-movil/releases/tag/v1.2-sprint1) | Completada |
| **Sprint 0** | Inception | [Inception](./Sprint-0-%E2%80%94-Inception) | [Retrospectiva 0](./Retrospectiva-Sprint-No.-0--%E2%80%90-Inception) · [acta](https://github.com/user-attachments/files/33910530/Acta.Retrospectiva.Sprint.No.0.pdf) | — | Completada |

---

## Reuniones y actas

| Iteración | Actas de las reuniones | Consolidado |
|---|---|---|
| **Sprint 3** | Semana 7: [17-nov](https://github.com/user-attachments/files/35251584/Acta_01_2026-11-17.pdf) y [20-nov](https://github.com/user-attachments/files/35251593/Acta_02_2026-11-20.pdf) · Semana 8: [24-nov](https://github.com/user-attachments/files/35437817/Acta_03_2026-11-24.pdf) y [26-nov](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S3_04_2026-11-26.pdf) | — |
| **Sprint 2** | [03-nov](https://github.com/user-attachments/files/34506324/ACTA.DE.REUNION.NUMERO.1.SPRINT.2.pdf) · [06-nov](https://github.com/user-attachments/files/34506345/ACTA.DE.REUNION.NUMERO.2.SPRINT.2.pdf) · [10-nov](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S2_03_2026-11-10.pdf) · [14-nov](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S2_04_2026-11-14.pdf) | [Semana 6 (PDF)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semana_6.pdf) |
| **Sprint 1** | [19-oct (retrospectiva del Inception y planeación)](https://github.com/user-attachments/files/33910530/Acta.Retrospectiva.Sprint.No.0.pdf) · [23-oct](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_02_2026-10-23.pdf) · [26-oct](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_03_2026-10-26.pdf) · [30-oct](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Acta_S1_04_2026-10-30.pdf) | [Semanas 3 y 4 (PDF)](https://raw.githubusercontent.com/wiki/AJDeLavalle/App-Vinilos-movil/actas/Evidencia_Reuniones_Semanas_3_y_4.pdf) |
| **Sprint 0** | [06-oct](https://github.com/user-attachments/files/33587254/Acta_01_2026-10-06.pdf) · [09-oct](https://github.com/user-attachments/files/33587257/Acta_02_2026-10-09.pdf) · [12-oct](https://github.com/user-attachments/files/33587259/Acta_03_2026-10-12.pdf) · [16-oct](https://github.com/user-attachments/files/33587265/Acta_04_2026-10-16.pdf) | — |

Las reglas de trabajo del equipo y el detalle de cada sprint están en [Seguimiento y Control](./Seguimiento-y-Control).

---

## Documentación de referencia

| Sección | Para qué sirve |
|---|---|
| [Visión del Proyecto](./Vision-del-Proyecto) | Estructura del negocio y visión del producto (Visual Story Map, Project Vision). |
| [Requerimientos](./Requerimientos) | Backlog: historias de usuario, reglas de negocio, mockups y prototipos, por sprint. |
| [Arquitectura del Sistema](./Arquitectura-del-Sistema) | Arquitectura técnica y de negocio para los desarrolladores (actualizada con las 8 HU). |
| [Documentación para Usuarios](./Documentacion-para-Usuarios) | Uso, instalación y configuración de la app. |
| [Alistamiento del ambiente](./Alistamiento-ambiente-de-desarrollo) | Cómo preparar el ambiente de desarrollo. |
| [Seguimiento y Control](./Seguimiento-y-Control) | Reglas de trabajo, Sprint Review, retrospectivas, dailies y burndown, por sprint. |

---

## Enlaces rápidos

- **App:** [última release](https://github.com/AJDeLavalle/App-Vinilos-movil/releases) · **Backend en Heroku:** https://vinilos-oozma-kappa-b117aeae2e73.herokuapp.com/albums · [Firebase](https://console.firebase.google.com/project/vinilos-backend-app/overview?hl=es) · [Repositorio del backend](https://github.com/caev03/BackVynils)
- **Gestión ágil:** [Tablero en GitHub Projects](https://github.com/users/AJDeLavalle/projects/1/views/1) · [Backlog en Jira](https://uniandes-miso-20261.atlassian.net/jira/software/c/projects/EPPA/boards/36?selectedIssue=EPPA-92) · [Team Canvas (Miro)](https://miro.com/app/board/uXjVHyie7TM=/?share_link_id=361921317593) · [User Story Map (Miro)](https://miro.com/app/board/uXjVHyCgK4g=/?share_link_id=312835533653)

---
*MISW-4203 Ingeniería de Software para Aplicaciones Móviles — Universidad de los Andes · [Volver al repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil)*
