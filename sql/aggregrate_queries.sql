-- sql/aggregate_queries.sql

-- Total revenue, tax, average per product
SELECT 
    product,
    SUM(total_amount) AS total_revenue,
    SUM(tax_amount) AS total_tax,
    AVG(total_amount) AS avg_order_amount
FROM orders
GROUP BY product;