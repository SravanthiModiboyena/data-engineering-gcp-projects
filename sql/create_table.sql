-- sql/create_tables.sql

CREATE TABLE orders (
    order_id STRING,
    product STRING,
    price DOUBLE,
    quantity INT,
    total_amount DOUBLE,
    tax_amount DOUBLE
);