SELECT order_id, COUNT(order_id) AS total_orders, SUM(price * quantity) AS total_amount
FROM default.orders_delta
GROUP BY order_id
ORDER BY total_amount DESC
LIMIT 10;
