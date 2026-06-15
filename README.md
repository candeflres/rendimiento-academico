# Análiisis de Rendimiento Académico y Deserción

## ಄ Descripción del Proyecto
Este proyecto consiste en el desarrollo de un modelo analítico y un tablero de control desarrollado en **Power BI** para evaluar el rendimiento académico, la aprobación y los patrones de deserción de los estudiantes. El análisis se centra específicamente en una asignatura crítica del **primer cuatrimestre en una carrera de la Facultad de Ciencias Económicas de Mar del Plata**, con el objetivo de identificar el impacto de las franjas horarias en el éxito estudiantil.

## ಄ Vista General del Dashboard
![Dashboard de Análisis](DASHBOARD_ANALISIS.png)

## ಄ Tecnologías utilizadas
El proyecto se estructuró en un pipeline de datos de tres etapas para garantizar la integridad y el anonimato de la información:

1. **Depuración y Anonimización (Microsoft Excel):** Se procesaron los datos crudos originales para estandarizar formatos y eliminar cualquier tipo de dato sensible o de identificación personal.
2. **Consultas y Extracción de Métricas (MySQL):** Se diseñaron consultas para agrupar, segmentar y calcular las variables académicas complejas directamente desde el motor de base de datos.
3. **Modelado y Visualización (Power BI):** Conexión de los resultados para la creación de un modelo de datos relacional y desarrollo de una interfaz visual orientada a la toma de decisiones.

## ಄ Estructura del Repositorio
* `dashboard_analisis`: Archivo fuente del proyecto en Power BI con los reportes interactivos y el modelo de datos.
* `dashboard_analisis.png`: Captura de pantalla en alta resolución del panel visual principal.
* `data_limpia`: Archivo Excel con los datos depurados, estandarizados y completamente anonimizados.
* `resultados_analisis`: Archivo Excel con el output estructurado extraído de las consultas SQL.
* `script_analisis_rendimiento`: Archivo conteniendo las queries estructuradas en MySQL utilizadas para el procesamiento de los indicadores.

---

## ಄ Análisis en Detalle e Indicadores Clave (KPIs)

<details>
<summary><b>.ᐟ 1. Índice de Aprobación Directa</b></summary>

* **Definición Analítica:** Porcentaje de estudiantes sobre el total de inscritos que logran promocionar o aprobar la asignatura en la primera instancia evaluativa ordinaria por cada turno.
* **Diagnóstico Situacional:** Se observa una marcada tendencia decreciente en el éxito directo a medida que avanza la jornada diaria. Las tasas de aprobación óptimas se concentran en las primeras franjas horarias, sufriendo un deterioro sistemático hacia los turnos tardíos.
</details>

<details>
<summary><b>.ᐟ 2. Tasa de Deserción Temprana </b></summary>

* **Definición Analítica:** Porcentaje de alumnos matriculados que no registran actividad ni presentación en ninguna de las instancias evaluativas obligatorias del cuatrimestre.
* **Diagnóstico Situacional:** El horario de cursada se consolida como un factor crítico y directamente proporcional a la deserción temprana. En el **Turno Noche**, este indicador se transforma en un indicador crítico de vulnerabilidad académica: el **44.78%** de los alumnos inscriptos abandona la asignatura sin rendir una sola instancia evaluativa.
</details>

<details>
<summary><b>.ᐟ 3. Deserción Post-Evaluación Inicial (Abandono Post-Parcial)</b></summary>

* **Definición Analítica:** Proporción de estudiantes que asistieron a la primera evaluación parcial, obtuvieron una calificación insuficiente y decidieron abandonar la cursada de manera anticipada, desistiendo de presentarse a la instancia obligatoria de recuperatorio.
* **Diagnóstico Situacional:** El **Turno Noche** vuelve a registrar el índice de desmotivación y abandono post-evaluación más alto del estudio (**9.95%**), evidenciando la dificultad de este segmento estudiantil para sostener la continuidad académica ante un resultado adverso inicial.
</details>

<details>
<summary><b>.ᐟ 4. Reprobación Crítica en Instancias Finales (Desaprobado en Ambos)</b></summary>

* **Definición Analítica:** Porcentaje de alumnos que mantuvieron la regularidad y persistencia hasta el cierre del ciclo (asistiendo a ambas instancias evaluativas o directamente al recuperatorio) pero no lograron alcanzar la calificación mínima de aprobación.
* **Diagnóstico Situacional (Interpretación Crítica):** Paradójicamente, el **Turno Mañana** presenta el mayor índice de alumnos reprobados en instancias finales (**20.56%**), mientras que el Turno Noche registra el menor (**8.46%**). 

*Nota Metodológica:* Este fenómeno no indica un mayor desempeño del alumnado nocturno en los exámenes recuperatorios, sino un **sesgo de supervivencia**: debido a la masiva deserción temprana en la noche, restan muy pocos alumnos activos para disputar las instancias finales, a diferencia del turno mañana donde la población estudiantil se mantiene mayoritariamente de pie hasta el final del ciclo.
</details>
