-- ДЗ к паре 6. Подготовка выполняется один раз в учебной базе.
-- При повторном подключении выполните только SET search_path.
CREATE SCHEMA hw06;
SET search_path TO hw06;

CREATE TABLE raw_deliveries (
    delivery_id integer PRIMARY KEY,
    delivery_date date NOT NULL,
    supplier_id integer NOT NULL,
    supplier_name text NOT NULL,
    supplier_phone text,
    items text NOT NULL
);

CREATE TABLE delivery_lines_1nf (
    delivery_id integer NOT NULL,
    delivery_date date NOT NULL,
    supplier_id integer NOT NULL,
    supplier_name text NOT NULL,
    supplier_phone text,
    product_id integer NOT NULL,
    product_title text NOT NULL,
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(10, 2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (delivery_id, product_id)
);

-- Формат позиции: product_id|product_title|quantity|unit_price
-- Разделитель позиций: ;
-- Имена и контакты вымышлены.
INSERT INTO raw_deliveries
    (delivery_id, delivery_date, supplier_id,
     supplier_name, supplier_phone, items)
VALUES
    (5001, '2026-11-16', 1, 'Север', '70000000001',
     '201|Тетрадь|10|45.50;202|Ручка|20|30.00'),
    (5002, '2026-11-17', 2, 'Вектор', '70000000002',
     '201|Тетрадь|5|44.00;203|Папка|8|120.00'),
    (5003, '2026-11-18', 1, 'Север', '70000000001',
     '202|Ручка|12|29.50');

SELECT * FROM raw_deliveries ORDER BY delivery_id;
SELECT * FROM delivery_lines_1nf;

-- Далее самостоятельно напишите перенос INSERT INTO ... SELECT.
-- Используйте string_to_table, split_part, CROSS JOIN LATERAL.
-- Команды и проверки сохраните в hw06.sql.
