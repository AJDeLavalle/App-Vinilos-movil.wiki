# Retrospectiva del Sprint 1 — Iteración No. 1

**Proyecto:** App Vinilos Móvil  
**Equipo:** Oozma Kappa — Grupo 01  
**Periodo:** 19 de octubre al 1 de noviembre de 2026  
**Fecha de retrospectiva:** 3 de noviembre de 2026  
**Metodología:** Scrum — Retrospectiva Estrella de Mar (Starfish)

## 1. Objetivo

Evaluar el proceso de desarrollo del Sprint 1 mediante la comparación entre la estimación inicial y la ejecución real, analizar la gráfica de velocidad (*Burndown Chart*), valorar el comportamiento del equipo y definir acciones de mejora para el Sprint 2.

La retrospectiva toma como referencia la retrospectiva del Inception, la planeación de Sprint 1, las evidencias del repositorio, la Wiki, el tablero y la coevaluación entre integrantes.

## 2. Planeación y estimación inicial

Durante la planeación se definió como objetivo desarrollar las funcionalidades de consulta de álbumes.

| Historia | Descripción | Estimación inicial |
|---|---|---:|
| HU01 | Consultar catálogo de álbumes | 3 puntos |
| HU02 | Consultar información detallada de un álbum | 3 puntos |
| **Total** | **2 historias de usuario** | **6 puntos** |

La iteración también contempló arquitectura Android, navegación, integración con el backend, pruebas y documentación.

## 3. Estimación frente a ejecución real

La estimación inicial representa el compromiso de trabajo asumido por el equipo. La ejecución real debe calcularse a partir de las historias que cumplieron la Definition of Done (DoD), no solamente de tareas que tuvieron actividad o código desarrollado.

| Indicador | Planeación inicial | Ejecución real | Análisis |
|---|---|---|---|
| HU comprometidas | 2 | Completar desde Wiki/tablero | Comparar historias aceptadas y pendientes |
| Puntos comprometidos | 6 | Completar desde gráfica de velocidad | Determinar puntos aceptados al cierre |
| HU terminadas | 2 | Completar con evidencia | Verificar criterios de aceptación |
| Puntos restantes | 0 esperados al cierre | Copiar saldo real del burndown | Identificar trabajo trasladado |
| Velocidad del Sprint | 6 puntos previstos | Puntos realmente aceptados | Base para planear la siguiente iteración |

**Fuente de los valores reales:** [Cálculo de la velocidad del proyecto](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/C%C3%A1lculo-de-la-velocidad).


## 4. Gráfica de velocidad — Burndown Chart

```html
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Burndown Chart Interactivo - App-Vinilos-movil</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8fafc;
        }
    </style>
</head>
<body class="p-4 md:p-8 text-slate-800">
    <div class="max-w-5xl mx-auto space-y-6">
        
        <!-- Encabezado Institucional / Proyecto -->
        <header class="bg-white p-6 rounded-xl shadow-sm border border-slate-200 flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
            <div>
                <span class="inline-block px-3 py-1 bg-amber-100 text-amber-800 text-xs font-semibold rounded-full mb-2">Sprint 1</span>
                <h1 class="text-2xl font-bold text-slate-900">App-Vinilos-movil — Burndown Chart</h1>
                <p class="text-sm text-slate-500">Equipo: <strong>Oozma Kappa (Grupo 01)</strong> | Universidad de los Andes</p>
            </div>
            <div class="flex items-center gap-3">
                <div class="text-right">
                    <p class="text-xs text-slate-400">Total Inicial</p>
                    <p class="text-xl font-bold text-indigo-600">6,00 SP</p>
                </div>
                <div class="h-8 w-px bg-slate-200"></div>
                <div class="text-right">
                    <p class="text-xs text-slate-400">Duración</p>
                    <p class="text-xl font-bold text-emerald-600">14 Días</p>
                </div>
            </div>
        </header>

        <!-- Contenedor del Gráfico -->
        <main class="bg-white p-6 rounded-xl shadow-sm border border-slate-200">
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-6 gap-2">
                <h2 class="text-lg font-semibold text-slate-800">Progreso de Story Points (Ideal vs. Real)</h2>
                <div class="flex items-center gap-4 text-xs font-medium">
                    <span class="flex items-center gap-1.5"><span class="w-3 h-3 rounded-full bg-indigo-500 inline-block"></span> Ideal Pendiente</span>
                    <span class="flex items-center gap-1.5"><span class="w-3 h-3 rounded-full bg-emerald-500 inline-block"></span> Real Pendiente</span>
                </div>
            </div>
            <div class="relative w-full h-80 sm:h-96">
                <canvas id="burndownChart"></canvas>
            </div>
        </main>

        <!-- Editor interactivo de datos -->
        <section class="bg-white p-6 rounded-xl shadow-sm border border-slate-200">
            <h3 class="text-md font-semibold text-slate-800 mb-4">Actualizar Avance Real por Día</h3>
            <div class="grid grid-cols-2 sm:grid-cols-4 md:grid-cols-7 gap-3" id="inputsContainer">
                <!-- Generado por JavaScript -->
            </div>
        </section>

    </div>

    <script>
        const sprintData = [
            { fecha: '19/10', dia: 1, ideal: 6.00, real: 6.00 },
            { fecha: '20/10', dia: 2, ideal: 5.54, real: 5.50 },
            { fecha: '21/10', dia: 3, ideal: 5.08, real: 5.10 },
            { fecha: '22/10', dia: 4, ideal: 4.62, real: 4.50 },
            { fecha: '23/10', dia: 5, ideal: 4.15, real: 4.00 },
            { fecha: '24/10', dia: 6, ideal: 3.69, real: 3.60 },
            { fecha: '25/10', dia: 7, ideal: 3.23, real: 3.20 },
            { fecha: '26/10', dia: 8, ideal: 2.77, real: 2.70 },
            { fecha: '27/10', dia: 9, ideal: 2.31, real: 2.20 },
            { fecha: '28/10', dia: 10, ideal: 1.85, real: 1.80 },
            { fecha: '29/10', dia: 11, ideal: 1.38, real: 1.30 },
            { fecha: '30/10', dia: 12, ideal: 0.92, real: 0.80 },
            { fecha: '31/10', dia: 13, ideal: 0.46, real: 0.40 },
            { fecha: '01/11', dia: 14, ideal: 0.00, real: 0.00 }
        ];

        const labels = sprintData.map(d => `${d.fecha} (D${d.dia})`);
        const idealValues = sprintData.map(d => d.ideal);
        let realValues = sprintData.map(d => d.real);

        const ctx = document.getElementById('burndownChart').getContext('2d');
        const chart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [
                    {
                        label: 'Ideal Pendiente (SP)',
                        data: idealValues,
                        borderColor: '#6366f1',
                        backgroundColor: 'rgba(99, 102, 241, 0.05)',
                        borderDash: [5, 5],
                        borderWidth: 2,
                        fill: true,
                        tension: 0.1
                    },
                    {
                        label: 'Real Pendiente (SP)',
                        data: realValues,
                        borderColor: '#10b981',
                        backgroundColor: 'rgba(16, 185, 129, 0.1)',
                        borderWidth: 3,
                        pointRadius: 4,
                        pointHoverRadius: 6,
                        pointBackgroundColor: '#10b981',
                        fill: true,
                        tension: 0.2
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                return ` ${context.dataset.label}: ${context.raw.toFixed(2)} SP`;
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        title: { display: true, text: 'Story Points (SP)' },
                        grid: { color: '#f1f5f9' }
                    },
                    x: {
                        grid: { display: false }
                    }
                }
            }
        });

        // Generar inputs interactivos
        const container = document.getElementById('inputsContainer');
        sprintData.forEach((item, index) => {
            const card = document.createElement('div');
            card.className = "bg-slate-50 p-2.5 rounded-lg border border-slate-200 flex flex-col items-center gap-1";
            card.innerHTML = `
                <span class="text-xs font-semibold text-slate-500">${item.fecha}</span>
                <label class="text-[10px] text-slate-400">Día ${item.dia}</label>
                <input 
                    type="number" 
                    step="0.01" 
                    min="0" 
                    max="6" 
                    value="${item.real.toFixed(2)}" 
                    data-index="${index}"
                    class="real-input w-full text-center text-xs font-bold bg-white border border-slate-300 rounded p-1 focus:outline-none focus:ring-2 focus:ring-emerald-500 text-slate-700"
                />
            `;
            container.appendChild(card);
        });

        // Listener para cambio en los valores de entrada
        document.querySelectorAll('.real-input').forEach(input => {
            input.addEventListener('input', (e) => {
                const idx = e.target.getAttribute('data-index');
                const val = parseFloat(e.target.value);
                if (!isNaN(val)) {
                    realValues[idx] = val;
                    chart.datasets[1].data = realValues;
                    chart.update();
                }
            });
        });
    </script>
</body>
</html>
```

<iframe src="https://github.com/user-attachments/files/34504173/burndown_chart_interactivo_sprint_1.html" width="100%" height="650px" frameborder="0"></iframe>


La Wiki del proyecto ya contiene la gráfica de velocidad del Sprint 1. Se debe conservar como evidencia principal y enlazarla desde esta retrospectiva.

**Gráfica oficial:** [Cálculo de velocidad — Wiki App Vinilos](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/C%C3%A1lculo-de-la-velocidad)

**Sprint 1:** [Página de la iteración](https://github.com/AJDeLavalle/App-Vinilos-movil/wiki/Sprint-No.1-%E2%80%90-Iteraci%C3%B3n-No.-1-de-Desarrollo)

### Interpretación de la gráfica

El *Burndown Chart* representa la cantidad de trabajo pendiente durante la iteración.

- **Eje X:** días o fechas del Sprint 1.
- **Eje Y:** puntos de historia pendientes.
- **Línea ideal:** reducción esperada del trabajo hasta llegar a cero al cierre.
- **Línea real:** evolución del trabajo pendiente según las historias terminadas y aceptadas.

La gráfica permite observar si el equipo avanzó al ritmo esperado o si el trabajo se concentró al final del sprint.

### Comparación de la trayectoria

| Elemento | Comportamiento esperado | Comportamiento real |
|---|---|---|
| Inicio del sprint | Todo el alcance comprometido está pendiente | Verificar valor inicial del gráfico |
| Durante el sprint | Reducción progresiva del esfuerzo | Analizar cambios de la línea real |
| Cierre | Cero puntos pendientes | Registrar saldo real |
| Velocidad | Cumplimiento del compromiso | Calcular con historias aceptadas |


## 5. Reflexión sobre el comportamiento del equipo

La comparación entre la estimación inicial y la ejecución real permite evaluar la capacidad del equipo para organizar, desarrollar, integrar y entregar las funcionalidades comprometidas.

El equipo inició la iteración con un alcance definido de dos historias de usuario y una distribución de responsabilidades. Esta planeación permitió establecer una referencia común para el desarrollo y orientar las actividades técnicas.

Durante la ejecución, el comportamiento del equipo debe evaluarse a partir de la evolución de la gráfica, el cierre de issues, la integración de pull requests, la ejecución de pruebas y la actualización de la documentación.

Si la línea real del burndown se mantuvo cercana a la ideal, esto indicaría que el equipo logró distribuir el esfuerzo de manera relativamente constante. Si la línea real se mantuvo por encima de la ideal o presentó reducciones concentradas al final, sería una señal de retrasos, tareas acumuladas, dependencias o dificultades de estimación.

La gráfica debe utilizarse para conversar y adaptar el trabajo durante el sprint, no únicamente para evaluar el resultado al finalizar.

## 6. Retrospectiva Estrella de Mar

| Categoría | Reflexión |
|---|---|
| **Seguir haciendo** | Mantener la distribución de responsabilidades, el uso de Kotlin, la arquitectura definida y las reuniones de seguimiento. |
| **Empezar a hacer** | Revisar el burndown en cada seguimiento, actualizar issues y registrar bloqueos oportunamente. |
| **Dejar de hacer** | Dejar tareas sin actualizar o asumir que una historia está terminada sin verificar sus criterios de aceptación. |
| **Hacer más** | Realizar revisiones de código entre compañeros, ejecutar pruebas tempranas y comunicar bloqueos. |
| **Hacer menos** | Concentrar las pruebas, documentación y cierre de tareas únicamente al final de la iteración. |

## 7. Seguimiento de acuerdos del Inception

| Acuerdo anterior | Evaluación | Mejora propuesta |
|---|---|---|
| Estimar antes de desarrollar | Verificar con acta de Sprint Planning | Revisar estimaciones y capacidad |
| Asignar responsables | Verificar issues | Mantener responsable visible |
| Actualizar tablero y Wiki | Contrastar fechas de actualización | Actualizar al terminar cada tarea |
| Comunicar bloqueos | Revisar actas y mensajes | Informar bloqueos de forma temprana |
| Revisar PR antes de integrar | Verificar aprobaciones | Exigir revisión antes del merge |
| Mantener pruebas y entregables actualizados | Verificar reportes | Integrar pruebas y documentación durante el sprint |

## 8. Coevaluación del equipo

Cada integrante debe evaluar a los otros tres compañeros en términos de colaboración, comunicación, cumplimiento, calidad y apoyo al equipo.

| Integrante | Fortaleza | Oportunidad de mejora |
|---|---|---|
| Antonio José De Lavalle Ospino — Product Owner | Definición y orientación del producto | Mejorar priorización y comunicación de cambios |
| Diego Felipe Montoya Carpintero — Developer | Desarrollo e integración | Comunicar bloqueos y documentar integraciones |
| Juan Diego Trujillo Montoya — Developer | Desarrollo de navegación e interfaz | Actualizar tablero y fortalecer revisión de código |
| Leonardo Augusto Mora Salazar — Scrum Master | Organización y seguimiento | Mejorar trazabilidad de compromisos y evidencias |

**Nota:** esta tabla es una síntesis inicial. Debe complementarse con los resultados auténticos de las coevaluaciones individuales; no sustituye las evaluaciones de los integrantes.

## 9. Acciones de mejora para Sprint 2

| Acción | Responsable | Indicador |
|---|---|---|
| Actualizar issues al cambiar de estado | Todos | Issues actualizados |
| Revisar PR antes de integrar | Developers | PR con aprobación |
| Ejecutar pruebas durante el desarrollo | Developers | Evidencia por historia |
| Actualizar el burndown durante el sprint | Scrum Master y equipo | Gráfica con datos de cada corte |
| Revisar estimaciones contra backlog | PO y Scrum Master | Planeación validada |
| Comunicar bloqueos anticipadamente | Todos | Bloqueos registrados y atendidos |

## 10. Conclusiones

La retrospectiva del Sprint 1 permite contrastar la planeación inicial con la ejecución real y reconocer que la velocidad del equipo debe medirse con historias terminadas y aceptadas.

El burndown chart proporciona una herramienta objetiva para identificar desviaciones, revisar la distribución del trabajo y mejorar la predictibilidad.

Para Sprint 2, el equipo acuerda fortalecer el seguimiento de issues, la revisión de pull requests, las pruebas tempranas, la comunicación de bloqueos y la actualización periódica de la Wiki.

La mejora esperada es lograr una ejecución más predecible, reducir acumulaciones al cierre y entregar funcionalidades con evidencia verificable.

**Participantes:** Antonio José De Lavalle Ospino, Diego Felipe Montoya Carpintero, Juan Diego Trujillo Montoya y Leonardo Augusto Mora Salazar.