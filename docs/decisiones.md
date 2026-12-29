# Registro de decisiones

Cada entrada cuenta un problema o una elección del proyecto: qué pasó, qué opciones había, qué se decidió y por qué. La más reciente va arriba.

## 2026-12-28 · Alcance del análisis y clave foránea de categorías

Decisiones tomadas después de la primera exploración (`sql/04_exploracion.sql`).

### 1. Categorías sin traducción

**Hallazgo:** 2 categorías de `olist_products` no están en la tabla de traducción (`portateis_cozinha_e_preparadores_de_alimentos` y `pc_gamer`), y 610 productos no tienen categoría (`NULL`).

**Decisión:** agregar a mano esas 2 categorías a `olist_product_category_name_translation` y crear la clave foránea de `olist_products.product_category_name` hacia esa tabla. Así la relación queda garantizada por la base de datos. Los 610 productos sin categoría no rompen la clave (una clave foránea admite `NULL`) y se tratarán como "sin categoría" en el análisis.

### 2. Pedidos que entran al análisis de retrasos

**Hallazgo:** 96.478 de los 99.441 pedidos están `delivered`; el resto (cancelados, sin disponibilidad, en proceso, enviados, etc.) nunca llegó al cliente. Además, 8 pedidos `delivered` no tienen `order_delivered_customer_date`.

**Decisión:** el análisis de retrasos usa solo pedidos `delivered` **con** fecha de entrega al cliente. Sin fecha de llegada no se puede medir el retraso.

### 3. Período del análisis

**Hallazgo:** los datos van del 4 de septiembre de 2016 al 17 de octubre de 2018, pero los bordes están incompletos: septiembre de 2016 (4 pedidos), noviembre de 2016 (ninguno), diciembre de 2016 (1), septiembre de 2018 (16) y octubre de 2018 (4).

**Decisión:** el análisis usa compras de **enero de 2017 a agosto de 2018**. Incluir los meses incompletos mostraría caídas falsas en cualquier serie por mes.

### Otros hallazgos (sin decisión necesaria)

- `customer_id` es un id por pedido y `customer_unique_id` identifica a la persona: 2.997 personas compraron más de una vez (cerca del 3 %).
- 2 pagos tienen 0 cuotas, probablemente un error de registro (un pago de contado es 1 cuota). Son 2 de 103.886 y no afectan el análisis.
- Noviembre de 2017 tiene casi el doble de pedidos que octubre (Black Friday): a tener en cuenta al analizar retrasos por temporada.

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
