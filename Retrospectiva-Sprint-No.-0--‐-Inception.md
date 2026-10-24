# Acta de retrospectiva Sprint No. 0 - Inception y Planeación del Sprint 1

**Proyecto:** App Vinilos Móvil  
**Equipo:** Oozma Kappa — Grupo 01  
**Fecha del acta:** 19 de octubre de 2026  
**Iteración evaluada:** Sprint 0 — Inception  
**Ceremonias documentadas:** Sprint Retrospective y Sprint Planning  
**Modalidad:** Reunión Virtual de equipo 
**Acta :** [Acta Retrospectiva Sprint No. 0](https://github.com/user-attachments/files/33910379/Acta.Retrospectiva.Sprint.No.0.pdf)
**Fuente de contexto:** [Wiki Sprint 0 — Inception](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Sprint-0-%E2%80%94-Inception)


## 1. Objetivo de la reunión

Examinar la eficacia del trabajo realizado en Inception, valorar la colaboración y el cumplimiento de compromisos, identificar causas de dificultades, acordar mejoras verificables y usar estos aprendizajes como entrada para la planeación del Sprint 1.

## 2. Integrantes convocados

| Integrante | Rol | Asistencia |
|---|---|---|
| Antonio José De Lavalle Ospino | Product Owner | Asistio |
| Diego Felipe Montoya Carpintero | Developer | Asistio |
| Juan Diego Trujillo Montoya | Developer | Asistio |
| Leonardo Augusto Mora Salazar | Scrum Master | Asistio |

**Fecha:** 19/10/2026. 
**Hora de inicio y cierre:** 19:30hl - 20:20hl.
**Responsable del acta propuesto:** Scrum Master.

## 3. Agenda propuesta

| Bloque | Resultado esperado |
|---|---|
| Apertura y reglas de participación | Objetivo compartido y ambiente de confianza |
| Inspección de Inception | Hechos, avances y pendientes |
| Start–Stop–Continue y causas | Priorización de oportunidades |
| Coevaluación y síntesis | Retroalimentación entre pares |
| Acuerdos SMART | Acciones con responsables y métricas |
| Planeación Sprint 1 | Objetivo, backlog y plan inicial |
| Cierre | Validación de compromisos |

## 4. Inspección y valoración del Sprint 0

La Wiki documenta la definición de ocho historias de usuario, estimaciones preliminares por 26 puntos, una distribución inicial en tres sprints, 30 tareas previstas, roles, acuerdos de coordinación, diseño UX/UI y decisiones tecnológicas para Android/Kotlin. Estas cifras son una línea base de planeación, no una afirmación de que todas las tareas fueron ejecutadas.

| Dimensión | Valoración propuesta | Sustento y oportunidad |
|---|---|---|
| Claridad del alcance | Favorable | Existe un conjunto inicial de historias; revisar prioridades y dependencias antes de comprometerlas |
| Organización del trabajo | Favorable con ajustes | Hay responsables y tareas previstas; verificar asignaciones y estados reales en GitHub |
| Comunicación | Requiere seguimiento | Se propusieron reuniones periódicas; conservar actas, decisiones y bloqueos |
| Calidad y pruebas | Requiere fortalecimiento | Definir evidencias de pruebas y revisión de cambios antes de cerrar historias |
| Trazabilidad | Requiere fortalecimiento | Vincular issues, pull requests, pruebas y entregables |


## 5. Retrospectiva Start–Stop–Continue

| Continuar (Continue) | Dejar de hacer (Stop) | Comenzar (Start) |
|---|---|---|
| Mantener documentación centralizada en Wiki | Dar por terminada una tarea sin evidencia | Vincular cada historia a issues y pull requests |
| Trabajar con historias y criterios de aceptación | Conservar estimaciones sin validación conjunta | Estimar por consenso y revisar capacidad |
| Asignar responsables visibles | Aplazar las pruebas hasta el final | Integrar pruebas desde el primer incremento |
| Revisar prototipos antes de programar | Dejar bloqueos sin comunicar | Registrar impedimentos en reuniones de seguimiento |


## 6. Coevaluación entre pares

**Procedimiento:** cada integrante evalúa de manera independiente a sus tres compañeros (12 formularios). No se realiza autoevaluación. Escala: 1 = insuficiente, 2 = bajo, 3 = aceptable, 4 = bueno, 5 = sobresaliente. Criterios: compromiso, comunicación, colaboración, calidad y participación, todos con igual peso.

### 6.1. Ejemplo ilustrativo de consolidación — NO VALIDADO

| Evaluado | Compromiso | Comunicación | Colaboración | Calidad | Participación | Promedio ilustrativo |
|---|---:|---:|---:|---:|---:|---:|
| Antonio José De Lavalle Ospino | 4.3 | 4.3 | 4.7 | 4.3 | 4.7 | 4.46 |
| Diego Felipe Montoya Carpintero | 4.7 | 4.7 | 4.3 | 4.3 | 4.7 | 4.54 |
| Juan Diego Trujillo Montoya | 4.3 | 4.0 | 4.7 | 4.7 | 4.3 | 4.46 |
| Leonardo Augusto Mora Salazar | 4.7 | 4.0 | 4.3 | 4.7 | 4.0 | 4.34 |


## 7. Decisiones y plan de mejora SMART — propuesta para ratificación

| ID | Acuerdo específico | Responsable propuesto | Fecha objetivo | Indicador y evidencia |
|---|---|---|---|---|
| A-01 | Validar estimaciones y dependencias de HU01 y HU02 en Planning Poker | Todo el equipo / Product Owner | Antes de iniciar desarrollo del Sprint 1 | Acta de estimación con consenso |
| A-02 | Actualizar issues, responsables, prioridad y estado de cada tarea del Sprint 1 | Scrum Master | Primer día del Sprint 1 | 100 % de tareas planificadas visibles en tablero |
| A-03 | Verificar conectividad y contrato de API para consulta de álbumes | Diego Felipe | Primera mitad del Sprint 1 | Evidencia de respuesta y manejo de errores |
| A-04 | Implementar revisión de pull requests antes de integrar cambios | Todos los desarrolladores | Durante Sprint 1 | 100 % de PR integrados con revisión |
| A-05 | Ejecutar pruebas de HU01 y HU02 antes de marcarlas Done | Leonardo y Juan Diego | Antes del cierre del Sprint 1 | Evidencia de pruebas y criterios de aceptación |
| A-06 | Registrar decisiones, bloqueos y seguimiento de acuerdos | Scrum Master | En cada reunión del Sprint 1 | Acta o registro por reunión |
| A-07 | Revisar la carga de trabajo y redistribuir tareas ante bloqueos | Equipo completo | En seguimiento de mitad de sprint | Registro de revisión y acciones |


## 8. Planeación del Sprint 1

### 8.1. Objetivo del sprint

Entregar un incremento funcional de App Vinilos Móvil que permita consultar el catálogo de álbumes y visualizar la información detallada de un álbum, integrado con el servicio backend y validado mediante pruebas y criterios de aceptación.

### 8.2. Sprint Backlog preliminar

| Historia | Alcance | Estimación preliminar | Resultado verificable |
|---|---|---:|---|
| HU01 | Consultar catálogo de álbumes | 3 puntos | Listado renderizado con datos de API y estados de carga/error |
| HU02 | Consultar detalle de álbum | 3 puntos | Navegación desde listado a detalle y presentación de información |
| **Total** | | **6 puntos** | **Incremento demostrable** |


### 8.3. Desglose técnico

| Tarea | Historia | Responsable propuesto | Criterio de verificación |
|---|---|---|---|
| Preparar proyecto Android, dependencias y estructura | Ambas | Leonardo | Compilación local exitosa |
| Configurar cliente HTTP y manejo de errores | Ambas | Diego Felipe | Petición de prueba y errores controlados |
| Implementar modelos y repositorio de álbumes | Ambas | Diego Felipe | Datos transformados correctamente |
| Implementar listado de álbumes | HU01 | Juan Diego | Listado visible y desplazable |
| Implementar pantalla de detalle | HU02 | Antonio José | Datos correctos para álbum seleccionado |
| Configurar navegación listado → detalle | HU02 | Juan Diego | Navegación reproducible |
| Validar diseño y accesibilidad básica | Ambas | Antonio José | Revisión visual y funcional |
| Preparar y ejecutar pruebas | Ambas | Leonardo y Juan Diego | Reporte de resultados |
| Actualizar Wiki y vincular evidencias | Ambas | Todo el equipo | Enlaces a issues, PR y pruebas |

### 8.4. Criterios de aceptación sugeridos

**HU01 — Consultar álbumes**

- Dado que el usuario abre el catálogo y existe conectividad, cuando se reciben datos válidos, entonces se muestra el listado de álbumes.
- Dado que la consulta está en curso, cuando aún no hay respuesta, entonces se informa el estado de carga.
- Dado que falla la petición, cuando ocurre el error, entonces la aplicación muestra un mensaje comprensible sin cerrarse inesperadamente.

**HU02 — Consultar detalle**

- Dado que el usuario visualiza el catálogo, cuando selecciona un álbum, entonces accede a su detalle.
- Dado que se consulta un álbum existente, cuando el backend responde, entonces se presentan los atributos previstos en el diseño.
- Dado que falla la consulta de detalle, cuando ocurre el error, entonces se muestra una alternativa de recuperación o retorno.

### 8.5. Definición de Terminado (DoD) propuesta

- Código integrado en la rama correspondiente mediante pull request revisado.
- Aplicación compila sin errores bloqueantes.
- Criterios de aceptación demostrados.
- Pruebas aplicables ejecutadas y documentadas.
- Estados de carga, vacío y error gestionados según el alcance de cada historia.
- Issue y evidencia de ejecución enlazados.
- Documentación técnica o de usuario actualizada cuando corresponda.
- Incremento demostrable al equipo y al Product Owner.

### 8.6. Riesgos y mitigación

| Riesgo | Señal temprana | Respuesta |
|---|---|---|
| Backend no disponible | Fallan las primeras solicitudes | Verificar contrato, ambiente y dependencia; usar dobles de prueba solo cuando corresponda |
| Retraso en integración | PR acumulados o conflictos frecuentes | Integrar cambios pequeños y revisar a diario |
| Capacidad insuficiente | Tareas sin progreso en mitad del sprint | Renegociar alcance con Product Owner sin reducir calidad |
| Defectos detectados tarde | No existen pruebas durante desarrollo | Automatizar y ejecutar pruebas de forma incremental |

## 9. Seguimiento y comprobación de mejoras

En el cierre del Sprint 1 se compararán los compromisos con las evidencias: porcentaje de tareas actualizadas, PR revisados, historias que cumplen DoD, acciones de mejora cerradas y bloqueos resueltos. Las métricas se usarán para aprendizaje y no para comparar el valor individual de los integrantes.

## 10. Cierre y validación del acta

La revisión de Inception evidencia una base inicial de alcance, diseño y organización. Para el Sprint 1, la prioridad de proceso será hacer visible el trabajo, validar estimaciones, probar temprano y documentar decisiones. 