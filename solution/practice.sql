-- 1.1. Фильтрация товаров
SELECT product_id, title, list_price
FROM p18_practice.products
WHERE category = 'Аксессуары'
  AND list_price BETWEEN 1000 AND 3000
ORDER BY list_price, product_id;

-- 1.2. Поиск по имени и городу
SELECT customer_id, name, city
FROM p18_practice.customers
WHERE city IN ('Москва', 'Санкт-Петербург')
  AND name ILIKE '%а%'
ORDER BY customer_id;

-- 1.3. Отсутствующие контакты
SELECT customer_id, name, COALESCE(email, 'Не указан') AS email_display
FROM p18_practice.customers
WHERE email IS NULL
ORDER BY customer_id;

-- 1.4. Классификация цены
SELECT product_id, title,
       CASE
           WHEN list_price >= 15000 THEN 'Дорогой'
           WHEN list_price >= 3000 THEN 'Средний'
           ELSE 'Бюджетный'
       END AS price_group
FROM p18_practice.products
ORDER BY product_id;

-- 1.5. Вторая страница каталога
SELECT product_id, title, list_price
FROM p18_practice.products
ORDER BY list_price DESC, product_id
LIMIT 2 OFFSET 2;

-- 2.1. Общая статистика заказов
SELECT COUNT(*) AS order_count,
       COUNT(DISTINCT customer_id) AS customer_count,
       MIN(order_date) AS first_order,
       MAX(order_date) AS last_order
FROM p18_practice.orders;

-- 2.2. Выручка по оплаченным заказам
SELECT o.order_id, COALESCE(SUM(i.quantity * i.sale_price), 0) AS revenue
FROM p18_practice.orders AS o
LEFT JOIN p18_practice.order_items AS i ON i.order_id = o.order_id
WHERE o.status = 'paid'
GROUP BY o.order_id
ORDER BY o.order_id;

-- 2.3. Активные покупатели
SELECT c.customer_id, c.name, COUNT(*) AS paid_count
FROM p18_practice.customers AS c
JOIN p18_practice.orders AS o USING (customer_id)
WHERE o.status = 'paid'
GROUP BY c.customer_id, c.name
HAVING COUNT(*) >= 2
ORDER BY c.customer_id;

-- 2.4. Продажи по всем товарам
SELECT p.product_id, p.title,
       SUM(CASE WHEN o.status = 'paid' THEN i.quantity ELSE 0 END) AS units_sold,
       SUM(CASE WHEN o.status = 'paid' THEN i.quantity * i.sale_price ELSE 0 END) AS revenue
FROM p18_practice.products AS p
LEFT JOIN p18_practice.order_items AS i ON i.product_id = p.product_id
LEFT JOIN p18_practice.orders AS o ON o.order_id = i.order_id
GROUP BY p.product_id, p.title
ORDER BY p.product_id;

-- 3.1. Роли и привилегии
BEGIN;
CREATE ROLE p18_analyst NOLOGIN;
CREATE ROLE p18_manager NOLOGIN;

REVOKE ALL ON SCHEMA p18_practice FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA p18_practice FROM PUBLIC;

GRANT USAGE ON SCHEMA p18_practice TO p18_analyst, p18_manager;
GRANT SELECT ON p18_practice.customers, p18_practice.products,
                p18_practice.orders, p18_practice.order_items
TO p18_analyst, p18_manager;
GRANT INSERT, UPDATE ON p18_practice.orders, p18_practice.order_items TO p18_manager;
COMMIT;

-- 3.2. Разрешённые операции
BEGIN;
SET LOCAL ROLE p18_analyst;
SELECT order_id, status FROM p18_practice.orders ORDER BY order_id;
ROLLBACK;

BEGIN;
SET LOCAL ROLE p18_manager;
UPDATE p18_practice.orders
SET status = status
WHERE order_id = 1001
RETURNING order_id, status;
ROLLBACK;

-- 3.2. Запрещённые операции. До задания 3.3 выполните каждый
-- закомментированный блок отдельно. После ошибки 42501 запустите ROLLBACK
-- отдельной командой в том же сеансе.
--
-- BEGIN;
-- SET LOCAL ROLE p18_analyst;
-- UPDATE p18_practice.orders SET status = status WHERE order_id = 1001;
-- ROLLBACK;
--
-- BEGIN;
-- SET LOCAL ROLE p18_manager;
-- UPDATE p18_practice.products SET list_price = list_price WHERE product_id = 101;
-- ROLLBACK;

-- 3.2. Матрица прав до отзыва
SELECT role_name, table_name,
       has_table_privilege(role_name, table_name, 'SELECT') AS can_read,
       has_table_privilege(role_name, table_name, 'INSERT') AS can_insert,
       has_table_privilege(role_name, table_name, 'UPDATE') AS can_update,
       has_table_privilege(role_name, table_name, 'DELETE') AS can_delete
FROM (VALUES
    ('p18_analyst', 'p18_practice.orders'),
    ('p18_manager', 'p18_practice.orders'),
    ('p18_manager', 'p18_practice.products')
) AS access_check(role_name, table_name)
ORDER BY role_name, table_name;

-- 3.3. Отзыв UPDATE и проверка прав менеджера
REVOKE UPDATE ON p18_practice.orders FROM p18_manager;

SELECT has_table_privilege('p18_manager', 'p18_practice.orders', 'SELECT') AS can_read,
       has_table_privilege('p18_manager', 'p18_practice.orders', 'INSERT') AS can_insert,
       has_table_privilege('p18_manager', 'p18_practice.orders', 'UPDATE') AS can_update,
       has_table_privilege('p18_manager', 'p18_practice.orders', 'DELETE') AS can_delete;
