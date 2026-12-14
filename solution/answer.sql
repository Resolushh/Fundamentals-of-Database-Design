-- Исходные таблицы и данные
CREATE TABLE categories (category_id integer PRIMARY KEY,
    title text NOT NULL UNIQUE);

CREATE TABLE items (
    item_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku text NOT NULL,
    title text NOT NULL,
    category_id integer NOT NULL REFERENCES categories(category_id),
    price_text text NOT NULL,
    stock integer NOT NULL DEFAULT 0 CHECK (stock >= 0),
    status text NOT NULL DEFAULT 'active',
    legacy_note text
);

CREATE TABLE incoming (
    sku text PRIMARY KEY, item_name text NOT NULL,
    category_id integer NOT NULL REFERENCES categories(category_id),
    price numeric(10,2) NOT NULL CHECK (price >= 0),
    stock integer NOT NULL CHECK (stock >= 0)
);

INSERT INTO categories (category_id, title) VALUES
    (1, 'Инструменты'),
    (2, 'Расходники'),
    (3, 'Оснастка');

INSERT INTO items (sku, title, category_id, price_text, stock, status,
    legacy_note) VALUES
    ('A101', 'Дрель', 1, '2400.00', 5, 'active', 'A'),
    ('B202', 'Свёрла', 2, '350', 12, 'active', 'B'),
    ('C303', 'Шлифмашина', 1, 'уточнить', 2, 'unknown', 'C'),
    ('D404', 'Насадка', 3, '600', 0, 'retired', 'D'),
    ('E505', 'Диск', 2, '120', 0, 'retired', NULL),
    ('F606', 'Перчатки', 2, '80', 8, 'active', 'F');

INSERT INTO incoming (sku, item_name, category_id, price, stock) VALUES
    ('I901', 'Кисть', 2, 180.00, 9),
    ('I902', 'Бита', 3, 250.00, 4);

SELECT * FROM items ORDER BY sku;
SELECT * FROM incoming ORDER BY sku;

-- 1.1. Место хранения
BEGIN;
ALTER TABLE items ADD COLUMN location text;
ALTER TABLE items ALTER COLUMN location SET DEFAULT 'Склад';
SELECT sku FROM items WHERE location IS NULL ORDER BY sku;
UPDATE items SET location = 'Склад' WHERE location IS NULL;
ALTER TABLE items ALTER COLUMN location SET NOT NULL;
ALTER TABLE items ADD CONSTRAINT items_sku_uk UNIQUE (sku);
COMMIT;

SELECT sku, location FROM items ORDER BY sku;

-- 1.2. Тип цены
BEGIN;
SELECT sku, price_text FROM items WHERE price_text = 'уточнить' ORDER BY sku;
UPDATE items SET price_text = '3100.50'
WHERE sku = 'C303' AND price_text = 'уточнить';

ALTER TABLE items ALTER COLUMN price_text TYPE numeric(10,2)
USING price_text::numeric(10,2);
ALTER TABLE items RENAME COLUMN price_text TO price;
ALTER TABLE items RENAME COLUMN title TO item_name;
COMMIT;

SELECT sku, item_name, price FROM items ORDER BY sku;

-- 1.3. Ограничения
BEGIN;
ALTER TABLE items ADD CONSTRAINT items_price_ck CHECK (price >= 0);
ALTER TABLE items ADD CONSTRAINT items_status_ck
CHECK (status IN ('active', 'paused', 'retired')) NOT VALID;

SELECT sku, status FROM items WHERE status = 'unknown' ORDER BY sku;
UPDATE items SET status = 'paused' WHERE status = 'unknown';
ALTER TABLE items VALIDATE CONSTRAINT items_status_ck;
COMMIT;

SELECT sku, status FROM items ORDER BY sku;

-- 2.1. Новые товары
INSERT INTO items (sku, item_name, category_id, price, stock)
VALUES ('N101', 'Шуруповёрт', 1, 3200.00, 3),
       ('N102', 'Рулетка', 3, 450.00, 6)
RETURNING sku, item_name, stock, location;

-- 2.2. Перенос поставки
INSERT INTO items (sku, item_name, category_id, price, stock)
SELECT sku, item_name, category_id, price, stock
FROM incoming
RETURNING sku, price, stock;

SELECT (SELECT count(*) FROM items) AS item_count,
       (SELECT count(*) FROM incoming) AS incoming_count;

-- 2.3. Повышение цен
SELECT i.sku, i.price, round(i.price * 1.10, 2) AS new_price
FROM items AS i
JOIN categories AS c ON c.category_id = i.category_id
WHERE c.title = 'Инструменты'
ORDER BY i.sku;

UPDATE items AS i
SET price = i.price * 1.10
FROM categories AS c
WHERE c.category_id = i.category_id AND c.title = 'Инструменты'
RETURNING i.sku, i.price;

-- 2.4. Удаление расходников
SELECT i.sku, i.item_name
FROM items AS i
JOIN categories AS c ON c.category_id = i.category_id
WHERE c.title = 'Расходники' AND i.stock = 0 AND i.status = 'retired'
ORDER BY i.sku;

DELETE FROM items AS i
USING categories AS c
WHERE c.category_id = i.category_id
  AND c.title = 'Расходники' AND i.stock = 0 AND i.status = 'retired'
RETURNING i.sku, i.item_name;

-- 2.5. Пропуск повтора
INSERT INTO items (sku, item_name, category_id, price, stock)
VALUES ('B202', 'Свёрла', 2, 999.00, 99),
       ('N103', 'Шестигранник', 3, 220.00, 5)
ON CONFLICT (sku) DO NOTHING
RETURNING sku, stock;

-- 2.6. Обновление остатков
SELECT sku, price, stock, stock + 4 AS new_stock
FROM items WHERE sku = 'A101';

INSERT INTO items AS i (sku, item_name, category_id, price, stock)
VALUES ('A101', 'Дрель', 1, 1000.00, 4),
       ('N104', 'Молоток', 1, 850.00, 2)
ON CONFLICT (sku) DO UPDATE
SET stock = i.stock + EXCLUDED.stock
RETURNING sku, price, stock;

-- 2.7. Очистка поставки
BEGIN;
SELECT * FROM incoming ORDER BY sku;
SELECT count(*) AS incoming_count FROM incoming;
TRUNCATE TABLE incoming;
SELECT count(*) AS incoming_count FROM incoming;
COMMIT;

-- Итог
SELECT count(*) AS item_count, sum(stock) AS total_stock,
       sum(price * stock) AS stock_value
FROM items;

SELECT count(*) AS incoming_count FROM incoming;
SELECT count(*) AS category_count FROM categories;
SELECT * FROM items ORDER BY sku;
