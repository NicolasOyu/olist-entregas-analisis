-- Completa la tabla de traducción de categorías y crea la clave foránea desde products.
-- Se ejecuta después de 01_crear_tablas.sql y 02_cargar_datos.sql.
-- Decisión del 2026-12-28 en docs/decisiones.md: 2 categorías de olist_products no tenían
-- traducción, y sin ellas la clave foránea no se podía crear.

-- 1. Agregar a mano las 2 categorías que faltan.
-- Herramientas: INSERT INTO ... VALUES con varias filas.
-- La categoría en portugués debe ser idéntica a la de olist_products para que la clave encuentre su pareja.
INSERT INTO olist_product_category_name_translation (product_category_name, product_category_name_english)
VALUES ('portateis_cozinha_e_preparadores_de_alimentos', 'portable_kitchen_and_food_preparation_devices'),
    ('pc_gamer', 'pc_gamer');

-- 2. Crear la clave foránea de products hacia la tabla de traducción.
-- Herramientas: ALTER TABLE ... ADD FOREIGN KEY ... REFERENCES.
-- Va después del INSERT: PostgreSQL revisa todas las filas existentes y rechazaría la clave
-- si alguna categoría no tuviera pareja. Los productos sin categoría (NULL) no la rompen.
ALTER TABLE olist_products
    ADD FOREIGN KEY (product_category_name)
    REFERENCES olist_product_category_name_translation (product_category_name);
