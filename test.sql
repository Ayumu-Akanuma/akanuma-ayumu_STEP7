設問１
SELECT
  users.name AS user_name,
  users.age,
  users.gender,
  orders.order_date,
  products.product_name,
  products.price,
  order_items.quantity,
  (products.price * order_items.quantity) AS total_price
FROM order_items
JOIN orders ON order_items.order_id = orders.id
JOIN users ON orders.user_id = users.id
JOIN products ON order_items.product_id = products.id
ORDER BY orders.order_date;
設問２
SELECT *
FROM users
WHERE YEAR(created_at) = 2024;
設問３
SELECT *
FROM users
WHERE age < 30
  AND gender = 'female';
設問４
SELECT product_name, price
FROM products;
設問５
SELECT
  users.name AS user_name,
  orders.order_date
FROM orders
JOIN users ON orders.user_id = users.id
ORDER BY orders.order_date;
設問６
SELECT
  products.product_name,
  order_items.quantity,
  products.price AS unit_price,
  (products.price * order_items.quantity) AS total_price
FROM order_items
JOIN products ON order_items.product_id = products.id
ORDER BY order_items.id;
設問７
SELECT
  users.name AS user_name,
  COUNT(orders.id) AS order_count
FROM users
JOIN orders ON users.id = orders.user_id
GROUP BY users.id, users.name
ORDER BY order_count DESC;
設問８
SELECT
  users.name AS user_name,
  SUM(products.price * order_items.quantity) AS total_amount
FROM users
JOIN orders ON users.id = orders.user_id
JOIN order_items ON orders.id = order_items.order_id
JOIN products ON order_items.product_id = products.id
GROUP BY users.id, users.name
ORDER BY total_amount DESC;
設問９
SELECT
  users.name AS user_name,
  SUM(products.price * order_items.quantity) AS total_amount
FROM users
JOIN orders ON users.id = orders.user_id
JOIN order_items ON orders.id = order_items.order_id
JOIN products ON order_items.product_id = products.id
GROUP BY users.id, users.name
ORDER BY total_amount DESC
LIMIT 1;
設問１０
SELECT
  products.product_name,
  SUM(order_items.quantity) AS total_ordered
FROM order_items
JOIN products ON order_items.product_id = products.id
GROUP BY products.id, products.product_name
ORDER BY total_ordered DESC;
設問１１
SELECT users.id, users.name
FROM users
LEFT JOIN orders ON users.id = orders.user_id
WHERE orders.id IS NULL;
設問１２
SELECT order_id
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;
設問１３
SELECT DISTINCT users.name
FROM users
JOIN orders ON users.id = orders.user_id
JOIN order_items ON orders.id = order_items.order_id
JOIN products ON order_items.product_id = products.id
WHERE products.product_name = 'テレビ';
設問１４
SELECT
  orders.order_date,
  users.name AS user_name,
  products.product_name,
  order_items.quantity,
  products.price * order_items.quantity AS total_amount
FROM order_items
JOIN orders ON order_items.order_id = orders.id
JOIN users ON orders.user_id = users.id
JOIN products ON order_items.product_id = products.id
ORDER BY orders.order_date, users.name;
設問１５
SELECT product_name
FROM (
  SELECT products.product_name,
         SUM(order_items.quantity) AS total_quantity
  FROM order_items
  JOIN products ON order_items.product_id = products.id
  GROUP BY products.id, products.product_name
) AS product_totals
ORDER BY total_quantity DESC
LIMIT 1;
設問１６
SELECT
  DATE_FORMAT(order_date, '%Y-%m') AS order_month,
  COUNT(*) AS order_count
FROM orders
GROUP BY order_month
ORDER BY order_month;
設問１７
SELECT products.id, products.product_name
FROM products
LEFT JOIN order_items ON products.id = order_items.product_id
WHERE order_items.product_id IS NULL;
設問１８
CREATE INDEX idx_product_id ON order_items(product_id);
設問１９
SELECT
  users.name AS user_name,
  AVG(order_totals.total_amount) AS avg_order_amount
FROM users
JOIN (
  SELECT
    orders.id AS order_id,
    orders.user_id,
    SUM(products.price * order_items.quantity) AS total_amount
  FROM orders
  JOIN order_items ON orders.id = order_items.order_id
  JOIN products ON order_items.product_id = products.id
  GROUP BY orders.id, orders.user_id
) AS order_totals ON users.id = order_totals.user_id
GROUP BY users.id, users.name
ORDER BY avg_order_amount DESC;
設問２０
SELECT
  users.name AS user_name,
  MAX(orders.order_date) AS latest_order_date
FROM users
JOIN orders ON users.id = orders.user_id
GROUP BY users.id, users.name
ORDER BY latest_order_date DESC;
設問２１
INSERT INTO users (id, name, age, gender, created_at)
VALUES (6, '中村愛', 25, '女性', '2025-06-01');
設問２２
INSERT INTO products (id, product_name, price)
VALUES (6, 'エアコン', 60000);
設問２３
INSERT INTO orders (id, user_id, order_date)
VALUES (10, 1, '2025-06-10');
設問２４
INSERT INTO order_items (order_id, product_id, quantity)
VALUES (10, 6, 1);
設問２５
UPDATE users
SET age = 24
WHERE name = '田中美咲' AND age = 23;
設問２６
UPDATE products
SET price = price * 1.10;
設問２７
UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date < '2024-05-01';
設問２８
DELETE FROM users
WHERE name = '高橋健一';
設問２９
DELETE FROM order_items
WHERE order_id = 5;
設問３０
DELETE FROM products
WHERE id NOT IN (
  SELECT DISTINCT product_id FROM order_items
);
