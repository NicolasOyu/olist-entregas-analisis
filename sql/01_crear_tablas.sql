--Tabla Olist_Customers
/*
 customer_id: Identificador único del cliente. (PK de la tabla Olist_Customers) 
 customer_unique_id: Identificador único del cliente en el sistema de Olist.
 customer_zip_code_prefix: Prefijo del código postal del cliente.
 customer_city: Ciudad del cliente.
 customer_state: Estado del cliente.
 */
CREATE TABLE olist_customers (
    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT,
    customer_zip_code_prefix TEXT,
    customer_city TEXT,
    customer_state TEXT
);
--Tabla Olist_Orders
/*
 order_id: Identificador único del pedido.
 customer_id: Identificador único del cliente.
 order_status: Estado del pedido.
 order_purchase_timestamp: Marca de tiempo de la compra del pedido.
 order_approved_at: Marca de tiempo de aprobación del pedido.
 order_delivered_carrier_date: Fecha de entrega al transportista del pedido.
 order_delivered_customer_date: Fecha de entrega al cliente del pedido.
 order_estimated_delivery_date: Fecha estimada de entrega del pedido.
 */
CREATE TABLE olist_orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT REFERENCES olist_customers(customer_id),
    order_status TEXT,
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);
--Tabla Olist_Products
/*
 product_id: Identificador único del producto.
 product_category_name: Nombre de la categoría del producto.
 product_name_lenght: Longitud del nombre del producto.
 product_description_lenght: Longitud de la descripción del producto.
 product_photos_qty: Cantidad de fotos del producto.
 product_weight_g: Peso del producto en gramos.
 product_length_cm: Longitud del producto en centímetros.
 product_height_cm: Altura del producto en centímetros.
 product_width_cm: Ancho del producto en centímetros.
 */
CREATE TABLE olist_products (
    product_id TEXT PRIMARY KEY,
    product_category_name TEXT,
    product_name_lenght INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty INTEGER,
    product_weight_g NUMERIC,
    product_length_cm NUMERIC,
    product_height_cm NUMERIC,
    product_width_cm NUMERIC
);
--Tabla Olist_Sellers
/*
 seller_id: Identificador único del vendedor.
 seller_zip_code_prefix: Prefijo del código postal del vendedor.
 seller_city: Ciudad del vendedor.
 seller_state: Estado del vendedor.
 */
CREATE TABLE olist_sellers (
    seller_id TEXT PRIMARY KEY,
    seller_zip_code_prefix TEXT,
    seller_city TEXT,
    seller_state TEXT
);
--Tabla Olist_Geolocation
/*
 geolocation_zip_code_prefix: Prefijo del código postal de la ubicación geográfica.
 geolocation_lat: Latitud de la ubicación geográfica.
 geolocation_lng: Longitud de la ubicación geográfica.
 geolocation_city: Ciudad de la ubicación geográfica.
 geolocation_state: Estado de la ubicación geográfica.
 */
CREATE TABLE olist_geolocation (
    geolocation_zip_code_prefix TEXT,
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION,
    geolocation_city TEXT,
    geolocation_state TEXT
);
--Tabla Olist_Orders_Items
/*
 order_id: Identificador único del pedido.
 order_item_id: Identificador único del artículo del pedido.
 product_id: Identificador único del producto.
 seller_id: Identificador único del vendedor.
 shipping_limit_date: Fecha límite de envío del pedido.
 price: Precio del artículo del pedido.
 freight_value: Valor del flete del artículo del pedido.
 */
CREATE TABLE olist_order_items (
    order_id TEXT REFERENCES olist_orders(order_id),
    order_item_id INTEGER,
    product_id TEXT REFERENCES olist_products(product_id),
    seller_id TEXT REFERENCES olist_sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(10, 2),
    freight_value NUMERIC(10, 2),
    PRIMARY KEY (order_id, order_item_id)
);
--Tabla Olist_Order_Payments
/*
 order_id: Identificador único del pedido.
 payment_sequential: Secuencia de pago del pedido.
 payment_type: Tipo de pago del pedido.
 payment_installments: Número de cuotas del pago del pedido.
 payment_value: Valor del pago del pedido.  
 */
CREATE TABLE olist_order_payments (
    order_id TEXT REFERENCES olist_orders(order_id),
    payment_sequential INTEGER,
    payment_type TEXT,
    payment_installments INTEGER,
    payment_value NUMERIC(10, 2),
    PRIMARY KEY (order_id, payment_sequential)
);
--Tabla Olist_Order_Reviews
/*
 review_id: Identificador único de la reseña del pedido.
 order_id: Identificador único del pedido.
 review_score: Puntuación de la reseña del pedido.
 review_comment_title: Título del comentario de la reseña del pedido.
 review_comment_message: Mensaje del comentario de la reseña del pedido.
 review_creation_date: Fecha de creación de la reseña del pedido.
 review_answer_timestamp: Marca de tiempo de la respuesta a la reseña del pedido.
 */
CREATE TABLE olist_order_reviews (
    review_id TEXT,
    order_id TEXT REFERENCES olist_orders(order_id),
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    PRIMARY KEY (review_id, order_id)
);
--Tabla Olist_Product_Category_Name_Translation
/*
 product_category_name: Nombre de la categoría del producto en portugués.
 product_category_name_english: Nombre de la categoría del producto en inglés.
 */
CREATE TABLE olist_product_category_name_translation (
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT
);