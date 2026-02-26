SELECT product, SUM(total_amount) AS total_sales
FROM ecommerce_orders
GROUP BY product
ORDER BY total_sales DESC;