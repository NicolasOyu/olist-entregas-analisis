--1. Clientes: ¿customer_unique_id se repite?
SELECT COUNT(*) FROM (SELECT 
    customer_unique_id, 
    COUNT(*) AS duplicados
FROM olist_customers
GROUP BY customer_unique_id
HAVING COUNT(*) > 1
ORDER BY duplicados DESC);
/*Hay 2997 registros con customer_unique_id repetido*/

--2. Categorías sin traducción.
SELECT C.product_category_name , COUNT(*)
FROM (SELECT A.product_category_name 
FROM olist_products AS A
LEFT JOIN olist_product_category_name_translation AS B 
ON A.product_category_name = B.product_category_name
WHERE B.product_category_name IS NULL) AS C
GROUP BY C.product_category_name;
/*Hay 610 registros cuya categoria no tienen contenido (NULL), "portateis_cozinha_e_preparadores_de_alimentos" y "pc_gamer" no tienen traducción*/

--3. Los pagos con 0 cuotas.
SELECT * FROM olist_order_payments 
WHERE payment_installments = 0;
/*Hay 2 registros con 0 cuotas ambos pagados con tarjeta de crédito. No parece un error ya que el costo no fue alto (58 reales y 129 reales)*/

--4. ¿Qué estados tienen los pedidos?
SELECT order_status, COUNT(*) FROM olist_orders
GROUP BY order_status
ORDER BY count;
/*Hay 2 pedidos aprobados, 5 creados, 301 en proceso, 314 en facturacion, 609 sin disponibilidad, 625 cancelados, 1107 enviados y 96478 entregados*/

--5.¿Hay pedidos "entregados" sin fecha de entrega?
SELECT * FROM olist_orders
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL;
/*Si existen y son 8*/

--6. ¿Qué período cubren los datos?
SELECT MIN(order_purchase_timestamp ), MAX(order_purchase_timestamp ), MAX(order_purchase_timestamp ) - MIN(order_purchase_timestamp )
FROM olist_orders;
/*Cubren 772 dias del 4 de Septiembre de 2016 al 17 de Octubre de 2018*/
SELECT DATE_TRUNC('month', order_purchase_timestamp) AS Date_Purchase, COUNT(*) 
FROM olist_orders
GROUP BY Date_Purchase
ORDER BY date_purchase;
/*
date_purchase	count
2016-09-01 00:00:00.000	4     Solo 4 pedidos en Septiembre de 2016
2016-10-01 00:00:00.000	324
2016-12-01 00:00:00.000	1     Solo 1 pedido en Diciembre de 2016
2017-01-01 00:00:00.000	800
2017-02-01 00:00:00.000	1.780
2017-03-01 00:00:00.000	2.682
2017-04-01 00:00:00.000	2.404
2017-05-01 00:00:00.000	3.700
2017-06-01 00:00:00.000	3.245
2017-07-01 00:00:00.000	4.026
2017-08-01 00:00:00.000	4.331
2017-09-01 00:00:00.000	4.285
2017-10-01 00:00:00.000	4.631
2017-11-01 00:00:00.000	7.544
2017-12-01 00:00:00.000	5.673
2018-01-01 00:00:00.000	7.269
2018-02-01 00:00:00.000	6.728
2018-03-01 00:00:00.000	7.211
2018-04-01 00:00:00.000	6.939
2018-05-01 00:00:00.000	6.873
2018-06-01 00:00:00.000	6.167
2018-07-01 00:00:00.000	6.292
2018-08-01 00:00:00.000	6.512
2018-09-01 00:00:00.000	16    Solo 16 pedidos en Septiembre de 2018
2018-10-01 00:00:00.000	4     Solo 4 pedidos en Octubre de 2018
*/