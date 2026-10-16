## Objetivo del Sprint Inception

El Sprint Inception tiene como propósito establecer las bases funcionales, técnicas, organizacionales y de diseño para el desarrollo de la aplicación móvil Vinilos.

Durante estas dos primeras semanas, el equipo organiza el backlog del producto, define la distribución de las historias de usuario en iteraciones, establece responsabilidades y acuerdos de trabajo, y prepara el diseño UX/UI que orientará la implementación.

### Objetivos específicos

1. Definir y documentar las ocho historias de usuario del MVP.
2. Estimar el esfuerzo mediante puntos de historia.
3. Distribuir las historias y tareas entre los tres sprints de desarrollo.
4. Configurar los mecanismos de seguimiento y gestión ágil.
5. Definir los responsables de las tareas.
6. Elaborar el diseño UX/UI y un prototipo wireframe navegable.
7. Documentar los acuerdos de trabajo y los horarios de reunión.
8. Registrar las evidencias de las reuniones de las semanas 1 y 2.
9. Incorporar los comentarios del equipo Uniandes.
10. Preparar el ambiente de desarrollo y la documentación inicial del proyecto.

## Información general y repositorio

| Elemento | Información |
|---|---|
| Nombre del proyecto | App Vinilos Móvil |
| Equipo | Oozma Kappa |
| Grupo | 01 |
| Sprint | Sprint 0 — Inception |
| Duración | Semanas 1 y 2 |
| Repositorio | [[App-Vinilos-movil](https://github.com/AJDeLavalle/App-Vinilos-movil)](https://github.com/AJDeLavalle/App-Vinilos-movil) |
| Wiki | [[Wiki del proyecto](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki) |
| Backend de referencia | [[BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils)](https://github.com/TheSoftwareDesignLab/BackVynils) |
| Gestión de tareas | GitHub Issues / Projects; Jira enlazado desde Home |
| Diseño | Wireframes y prototipo navegable |
| Tecnología propuesta | Android / Kotlin |

### Equipo de trabajo

| Integrante | Usuario GitHub | Rol |
|---|---|---|
| Antonio José De Lavalle Ospino | [[AJDeLavalle](https://github.com/AJDeLavalle)](https://github.com/AJDeLavalle) | Product Owner |
| Diego Felipe Montoya Carpintero | [[diegomotoca](https://github.com/diegomotoca)](https://github.com/diegomotoca) | Developer |
| Juan Diego Trujillo Montoya | [[juan-trimo](https://github.com/juan-trimo)](https://github.com/juan-trimo) | Developer |
| Leonardo Augusto Mora Salazar | [[Augustomoras](https://github.com/Augustomoras)](https://github.com/Augustomoras) | Scrum Master |

### Responsabilidades propuestas

**Product Owner:** priorizar el backlog, aclarar los requerimientos y validar el valor funcional de las historias.

**Scrum Master:** facilitar las reuniones, apoyar la eliminación de impedimentos y promover el seguimiento de los acuerdos.

**Developers:** participar en la estimación, diseñar, implementar, integrar y probar las funcionalidades comprometidas.

Estas responsabilidades complementan los roles registrados en la página principal de la Wiki.

## 3. Backlog del producto

El MVP contempla ocho historias de usuario relacionadas con álbumes, artistas, coleccionistas y canciones.

### Historias de usuario y estimaciones

| ID | Historia de usuario | Rol funcional | Puntos | Sprint |
|---|---|---|---:|---|
| HU01 | Consultar catálogo de álbumes | Visitante | 3 | 1 |
| HU02 | Consultar información detallada de un álbum | Visitante | 3 | 1 |
| HU03 | Consultar listado de artistas | Visitante | 2 | 2 |
| HU04 | Consultar información detallada de un artista | Visitante | 3 | 2 |
| HU07 | Crear un álbum | Coleccionista | 5 | 2 |
| HU05 | Consultar listado de coleccionistas | Visitante | 2 | 3 |
| HU06 | Consultar información detallada de un coleccionista | Visitante | 3 | 3 |
| HU08 | Asociar tracks con un álbum | Coleccionista | 5 | 3 |
| **Total** | **8 historias** | | **26** | |

**Estado:** estimaciones propuestas por el Product Owner, pendientes de validación formal por el equipo.

### Método de estimación

Se propone utilizar Planning Poker con una escala de Fibonacci:

`1, 2, 3, 5, 8`

La estimación considera la complejidad técnica, el esfuerzo de implementación, la integración con el backend y las pruebas necesarias.

Las historias de consulta presentan un esfuerzo menor que las funcionalidades de creación y asociación de información.

**Evidencia de estimación:** [PENDIENTE: acta o registro de Planning Poker].

### Distribución por iteración

| Iteración | Historias | Puntos | Objetivo |
|---|---|---:|---|
| Sprint 1 | HU01, HU02 | 6 | Catálogo y detalle de álbumes |
| Sprint 2 | HU03, HU04, HU07 | 10 | Artistas y creación de álbumes |
| Sprint 3 | HU05, HU06, HU08 | 10 | Coleccionistas y asociación de tracks |
| **Total** | **8 HU** | **26** | **MVP completo** |

La distribución busca permitir que al finalizar Sprint 2 estén implementadas cinco historias y al finalizar Sprint 3 las ocho historias.

### Enlaces de gestión

- [[Requerimientos y backlog documentado](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Requerimientos)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Requerimientos)
- [[Issues del repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil/issues)](https://github.com/AJDeLavalle/App-Vinilos-movil/issues)
- [[Projects del repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil/projects)](https://github.com/AJDeLavalle/App-Vinilos-movil/projects)
- [[Milestones del repositorio](https://github.com/AJDeLavalle/App-Vinilos-movil/milestones)](https://github.com/AJDeLavalle/App-Vinilos-movil/milestones)
- [[User Story Map](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki)

**Nota:** los enlaces anteriores permiten acceder a las secciones correspondientes; la existencia y asignación de cada issue y milestone debe verificarse antes de la entrega.

## Planeación de tareas

La propuesta de planeación contempla 30 tareas distribuidas entre los tres sprints.

Cada tarea deberá registrarse en la herramienta de gestión correspondiente, indicando:

- Identificador y descripción.
- Historia de usuario asociada.
- Responsable.
- Milestone o iteración.
- Tipo de actividad.
- Estado de avance.
- Criterios de aceptación o terminación.

### Sprint 1 — Álbumes

| ID | Tarea | Responsable |
|---|---|---|
| T01 | Crear proyecto Android, paquetes y dependencias | Augustomoras |
| T02 | Configurar cliente HTTP y conexión al backend | diegomotoca |
| T03 | Implementar navegación base | juan-trimo |
| T04 | Documentar arquitectura | AJDeLavalle |
| T05 | Definir estrategia de pruebas | Augustomoras |
| T06 | Diseñar pantallas de álbumes | AJDeLavalle |
| T07 | Implementar modelo, repositorio y ViewModel de álbumes | diegomotoca |
| T08 | Implementar catálogo de álbumes | juan-trimo |
| T09 | Implementar detalle de álbum | AJDeLavalle |
| T10 | Integrar navegación, carga y errores | diegomotoca |
| T11 | Ejecutar pruebas Espresso HU01 y HU02 | Augustomoras / juan-trimo |
| T12 | Generar APK y documentar configuración | Augustomoras |

### Sprint 2 — Artistas y creación

| ID | Tarea | Responsable |
|---|---|---|
| T13 | Implementar modelo, repositorio y ViewModel de artistas | diegomotoca |
| T14 | Implementar listado de artistas | juan-trimo |
| T15 | Implementar detalle de artista | AJDeLavalle |
| T16 | Diseñar formulario de creación de álbum | AJDeLavalle |
| T17 | Implementar formulario y validaciones | Augustomoras |
| T18 | Integrar creación de álbum con API | diegomotoca |
| T19 | Ejecutar pruebas Espresso HU03, HU04 y HU07 | juan-trimo / Augustomoras |
| T20 | Realizar medición inicial de desempeño | AJDeLavalle |
| T21 | Actualizar estrategia de pruebas, APK y arquitectura | Augustomoras |

### Sprint 3 — Coleccionistas y tracks

| ID | Tarea | Responsable |
|---|---|---|
| T22 | Implementar modelo, repositorio y ViewModel de coleccionistas | juan-trimo |
| T23 | Implementar listado de coleccionistas | diegomotoca |
| T24 | Implementar detalle de coleccionista | AJDeLavalle |
| T25 | Diseñar e implementar formulario de tracks | Augustomoras |
| T26 | Integrar asociación de tracks con API | diegomotoca |
| T27 | Ejecutar pruebas Espresso HU05, HU06 y HU08 | juan-trimo / Augustomoras |
| T28 | Realizar pruebas exploratorias | AJDeLavalle |
| T29 | Revisar accesibilidad | juan-trimo |
| T30 | Medir desempeño final, generar APK y documentación | Augustomoras |

**Importante:** esta tabla corresponde a la propuesta de distribución registrada en Requerimientos. La asignación definitiva deberá coincidir con los issues y milestones publicados.

## Tablero de gestión ágil

### Flujo de trabajo propuesto

`TO-DO → Diseño → Implementación → Integración → Pruebas → Done`

| Columna | Descripción |
|---|---|
| TO-DO | Actividades pendientes de iniciar |
| Diseño | Actividades de diseño técnico o UX/UI |
| Implementación | Desarrollo de funcionalidades |
| Integración | Integración de componentes y backend |
| Pruebas | Validación funcional y técnica |
| Done | Actividades terminadas conforme a criterios de aceptación |

La configuración deberá ajustarse a las columnas obligatorias de las instrucciones académicas.

### Gestión de milestones

Se deben establecer tres milestones:

- Sprint 1 — Álbumes.
- Sprint 2 — Artistas y creación de álbumes.
- Sprint 3 — Coleccionistas y tracks.

Las tareas deberán asignarse a su iteración y a uno o más responsables.

**Evidencia:** [PENDIENTE: enlace al tablero configurado y captura con las tareas].

## Diseño UX/UI

### Objetivo

Definir las interfaces, los componentes gráficos y las transiciones que permitan implementar las ocho historias de usuario del MVP.

El prototipo debe ser de calidad wireframe, navegable y permitir comprobar los principales flujos funcionales antes de iniciar el desarrollo.

### Inventario de pantallas

| ID | Pantalla | HU | Componentes principales |
|---|---|---|---|
| P00 | Navegación principal | Todas | Barra inferior y navegación |
| P01 | Catálogo de álbumes | HU01 | Tarjetas, portadas, nombres y artistas |
| P02 | Detalle de álbum | HU02 | Portada, información, tracks y comentarios |
| P03 | Listado de artistas | HU03 | Lista, fotografías y nombres |
| P04 | Detalle de artista | HU04 | Información, álbumes y premios |
| P05 | Listado de coleccionistas | HU05 | Lista de coleccionistas |
| P06 | Detalle de coleccionista | HU06 | Datos, gustos y álbumes |
| P07 | Crear álbum | HU07 | Formulario, validaciones y botón guardar |
| P08 | Asociar tracks | HU08 | Formulario, duración y confirmación |

### Navegación del prototipo

```text
Navegación principal
│
├── Álbumes
│   ├── Catálogo (P01)
│   │   └── Detalle (P02)
│   │       └── Asociar track (P08)
│   └── Crear álbum (P07)
│
├── Artistas
│   └── Listado (P03)
│       └── Detalle (P04)
│
└── Coleccionistas
    └── Listado (P05)
        └── Detalle (P06)
```

### Transiciones funcionales

| Origen | Acción | Destino |
|---|---|---|
| P01 | Seleccionar álbum | P02 |
| P01 | Pulsar crear álbum | P07 |
| P07 | Guardar correctamente | P01 |
| P02 | Pulsar agregar track | P08 |
| P08 | Guardar correctamente | P02 |
| P03 | Seleccionar artista | P04 |
| P05 | Seleccionar coleccionista | P06 |

El diseño debe contemplar estados de carga, errores de conexión, listas vacías y formularios con campos inválidos.

### Evidencia del prototipo

**Herramienta:** [PENDIENTE: Figma, Miro u otra].

**Enlace al prototipo navegable:** [PENDIENTE].

**Capturas de las pantallas:** [PENDIENTE].

**Validación de los ocho flujos:** [PENDIENTE].

No basta con documentar las pantallas: se requiere un prototipo real en el que se puedan ejecutar las transiciones.

## Reuniones y acuerdos de trabajo

### Franja de reunión

La Wiki principal del proyecto establece los siguientes horarios:

| Día | Hora | Zona horaria |
|---|---|---|
| Lunes | 7:00 p. m. | UTC-5 |
| Viernes | 7:00 p. m. | UTC-5 |

**Modalidad y herramienta:** Virtual (Zoom 0 Teams).

La reunión de los lunes se utilizará para coordinación, revisión del backlog, asignación de tareas, seguimiento y resolución de impedimentos, de acuerdo con la agenda definida por el equipo.

### Reglas de trabajo propuestas para aprobación

1. Mantener las tareas actualizadas en la herramienta de gestión.
2. Asignar cada tarea a un responsable y a una iteración.
3. Comunicar oportunamente impedimentos y riesgos.
4. Utilizar ramas de trabajo para los cambios de código.
5. Documentar los cambios relevantes mediante pull requests.
6. Revisar el código antes de integrarlo a la rama principal.
7. Ejecutar las pruebas pertinentes antes de cerrar tareas.
8. Registrar los acuerdos de las reuniones.
9. Mantener actualizada la Wiki.
10. Respetar los criterios de aceptación de las historias.


### Definición de Terminado (DoD) propuesta

Una tarea podrá marcarse como terminada cuando:

- Cumpla sus criterios de aceptación.
- Tenga los cambios integrados cuando corresponda.
- Se hayan ejecutado las pruebas aplicables.
- No presente defectos bloqueantes conocidos.
- Tenga actualizada la documentación necesaria.
- Cuente con evidencia verificable.


## Evidencias de reuniones — Semanas 1 y 2

### Reunión de la semana 1

| Campo | Registro |
|---|---|
| Fecha | [PENDIENTE] |
| Hora | [PENDIENTE] |
| Participantes | [PENDIENTE] |
| Modalidad | [PENDIENTE] |
| Objetivo | Planeación inicial del proyecto |
| Acta | [PENDIENTE] |
| Grabación | [PENDIENTE] |

**Agenda:**

1. Presentación del equipo y responsabilidades.
2. Revisión de las ocho historias de usuario.
3. Estimación de esfuerzo.
4. Organización del backlog.
5. Definición de herramientas y acuerdos.

**Decisiones tomadas:** [REGISTRAR DECISIONES REALES].

**Compromisos y responsables:** [PENDIENTE].

### Reunión de la semana 2

| Campo | Registro |
|---|---|
| Fecha | [PENDIENTE] |
| Hora | [PENDIENTE] |
| Participantes | [PENDIENTE] |
| Modalidad | [PENDIENTE] |
| Objetivo | Validación de la planeación y diseño |
| Acta | [PENDIENTE] |
| Grabación | [PENDIENTE] |

**Agenda:**

1. Revisar tareas y responsables.
2. Validar distribución por sprint.
3. Revisar diseño UX/UI.
4. Verificar el prototipo navegable.
5. Revisar observaciones Uniandes.
6. Identificar riesgos y pendientes.

**Decisiones tomadas:** [REGISTRAR DECISIONES REALES].

**Compromisos y responsables:** [PENDIENTE].

## Comentarios del equipo Uniandes

Las observaciones académicas deben quedar registradas con su correspondiente acción de mejora y evidencia.

| ID | Comentario recibido | Acción realizada | Responsable | Evidencia |
|---|---|---|---|---|
| OBS-01 | [PENDIENTE] | [PENDIENTE] | [PENDIENTE] | [ENLACE] |
| OBS-02 | [PENDIENTE] | [PENDIENTE] | [PENDIENTE] | [ENLACE] |
| OBS-03 | [PENDIENTE] | [PENDIENTE] | [PENDIENTE] | [ENLACE] |

Si no se han recibido comentarios, registrar expresamente esa situación y la fecha de verificación.

## Retrospectiva de Inception

La retrospectiva permitirá identificar fortalezas, dificultades y acciones de mejora antes de iniciar Sprint 1.

| Categoría | Pregunta | Resultado |
|---|---|---|
| Fortalezas | ¿Qué funcionó bien? | [PENDIENTE] |
| Dificultades | ¿Qué problemas se presentaron? | [PENDIENTE] |
| Aprendizajes | ¿Qué aprendimos? | [PENDIENTE] |
| Mejoras | ¿Qué debemos cambiar? | [PENDIENTE] |
| Compromisos | ¿Quién hará qué y cuándo? | [PENDIENTE] |


## Entregables de Inception

| Entregable | Evidencia requerida | Estado |
|---|---|---|
| Repositorio | URL pública accesible | Disponible |
| Backlog de producto | 8 historias y 26 puntos propuestos | Documentado |
| Planeación | Distribución de tareas por sprint | Documentada |
| Responsables | Asignaciones en herramienta de gestión | Por verificar |
| Milestones | Iteraciones configuradas | Por verificar |
| Tablero | Columnas y tareas visibles | Por verificar |
| Wiki | Secciones por sprint | Parcialmente documentada |
| Reuniones | Horario de lunes y viernes | Documentado |
| Reglas de trabajo | Acuerdos aprobados | Pendiente |
| Evidencias semanas 1 y 2 | Actas, bitácoras o grabaciones | Pendiente |
| Diseño UX/UI | Pantallas y transiciones | Especificado |
| Prototipo navegable | Enlace funcional | Pendiente |
| Comentarios Uniandes | Registro de ajustes | Pendiente |
| Retrospectiva | Resultados y acciones | Pendiente |

## Enlaces de referencia

- [[Home — Wiki App Vinilos](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki)
- [[Requerimientos](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Requerimientos)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Requerimientos)
- [[Arquitectura del Sistema](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Arquitectura-del-Sistema)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Arquitectura-del-Sistema)
- [[Seguimiento y Control](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Seguimiento-y-Control)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Seguimiento-y-Control)
- [[Alistamiento del ambiente de desarrollo](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Alistamiento-ambiente-de-desarrollo)](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Alistamiento-ambiente-de-desarrollo)
- [[Repositorio principal](https://github.com/AJDeLavalle/App-Vinilos-movil)](https://github.com/AJDeLavalle/App-Vinilos-movil)
- [[Backend BackVynils](https://github.com/TheSoftwareDesignLab/BackVynils)](https://github.com/TheSoftwareDesignLab/BackVynils)

---

**Equipo Oozma Kappa — Grupo 01**  
**Sprint 0 — Inception, semanas 1 y 2**  
**Universidad de los Andes**

*Documento de planeación y seguimiento. Actualizar los campos pendientes con los acuerdos y evidencias reales antes de la entrega.*