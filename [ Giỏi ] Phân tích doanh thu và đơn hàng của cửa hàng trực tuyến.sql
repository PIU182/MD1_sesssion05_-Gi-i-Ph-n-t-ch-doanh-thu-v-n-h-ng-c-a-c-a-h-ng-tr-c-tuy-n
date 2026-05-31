CREATE TABLE customers (
customer_id SERIAL PRIMARY KEY,
customer_name VARCHAR(100),
city VARCHAR(50)
);

CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
customer_id INT REFERENCES customers(customer_id),
order_date DATE,
total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
 item_id SERIAL PRIMARY KEY,
 order_id INT REFERENCES orders(order_id),
 product_name VARCHAR(100),
 quantity INT,
 price NUMERIC(10,2)
);

SELECT c.customer_name cn, o.order_date od, o.total_amount ta
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

SELECT
SUM(total_amount) total_revenue,
AVG(total_amount) average_order_value,
MAX(total_amount) max_order_amount,
MIN(total_amount) min_order_amount,
COUNT(order_id) order_count
FROM orders;

SELECT c.city, SUM(o.total_amount) total_revenue
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000;

SELECT c.customer_name, o.order_date, oi.product_name, oi.quantity, oi.price
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id;

SELECT c.customer_name, SUM(o.total_amount) AS total_revenue
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) = (
    SELECT MAX(t.total_revenue)
    FROM (
        SELECT SUM(total_amount) total_revenue
        FROM orders
        GROUP BY customer_id
    ) t
);