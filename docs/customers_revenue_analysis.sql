SELECT * FROM `airy-media-488503-f9.ecommerce_dw.orders` LIMIT 10;

SELECT customer_id,
       SUM(order_amount) AS total_spent,
       COUNT(order_id) AS total_orders
FROM `airy-media-488503-f9.ecommerce_dw.orders`
GROUP BY customer_id
ORDER BY total_spent DESC;

SELECT customer_id,
       SUM(order_amount) AS total_spent
FROM `airy-media-488503-f9.ecommerce_dw.orders`
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

SELECT order_date,
       SUM(order_amount) AS daily_sales
FROM `airy-media-488503-f9.ecommerce_dw.orders`
GROUP BY order_date
ORDER BY order_date;

SELECT ROUND(AVG(order_amount),2) AS avg_order_value
FROM `airy-media-488503-f9.ecommerce_dw.orders`;

SELECT 
  FORMAT_DATE('%Y-%m', DATE(order_date)) AS month,
  SUM(order_amount) AS monthly_revenue
FROM `airy-media-488503-f9.ecommerce_dw.orders`
GROUP BY month
ORDER BY month;

SELECT 
  product_id,
  SUM(order_amount) AS revenue
FROM `airy-media-488503-f9.ecommerce_dw.orders`
GROUP BY product_id
ORDER BY revenue DESC;




