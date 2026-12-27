# Registro de decisiones

Cada entrada cuenta un problema o una elección del proyecto: qué pasó, qué opciones había, qué se decidió y por qué. La más reciente va arriba.

## 2026-12-26 · Clave primaria de `olist_order_reviews`

**Problema:** al cargar las reseñas, la clave primaria en `review_id` falló: el mismo `review_id` aparece más de una vez (fila 3.508 del archivo).

**Investigación** (cargando el CSV en una tabla de staging sin restricciones):
- 99.224 filas, pero solo 98.410 `review_id` distintos: 814 filas de más, repartidas en 789 ids repetidos.
- En un `review_id` repetido, todas las columnas son iguales (puntaje, título, mensaje y fechas) excepto `order_id`.
- Al revés también pasa: 547 pedidos tienen más de una reseña (551 filas de más).

**Interpretación:** una misma reseña puede aplicar a varios pedidos (por ejemplo, pedidos que llegaron juntos y recibieron una sola encuesta). Cada fila del archivo es "una reseña aplicada a un pedido", no "una reseña".

**Opciones:**
- A. Clave compuesta `(review_id, order_id)`: se conservan todas las filas.
- B. Eliminar los `review_id` repetidos: se pierden reseñas reales de pedidos.
- C. Quitar la clave primaria: carga todo, pero sin protección contra duplicados.

**Decisión:** opción A. Las reseñas son la medida de satisfacción que el proyecto quiere explicar; borrarlas quitaría información de los pedidos afectados.

**Pendiente para el análisis:** decidir qué reseña cuenta para los 547 pedidos que tienen más de una.

## 2026-12-22 · Organización del proyecto

**Contexto:** el proyecto es parte de la fase 1 de mi ruta de ingeniería de datos y también va a mi portafolio.

**Decisiones:**
- El proyecto avanza por etapas, en paralelo con lo que voy aprendiendo: SQL → Python → modelado → Power BI.
- Sin metodología formal (sin Scrum ni sprints), pero cada tarea va en su propia rama y entra a `main` con un pull request revisado.
- El README va en inglés, porque buena parte de las vacantes de datos están en ese idioma; las decisiones, la bitácora y los comentarios del código van en español.
- Los datos crudos no se suben a GitHub: se descargan de Kaggle y viven en `data/raw/`, que Git ignora.
- Los problemas de calidad de los datos se descubren al explorar, no se buscan de antemano en internet, para practicar cómo se trabaja con datos reales.
