SET search_path TO hw06;

-- 1. Исходные данные: ; разделяет товары, | - поля.
SELECT delivery_id, supplier_name, items
FROM raw_deliveries
ORDER BY delivery_id;

-- 2. Перенос в 1НФ
INSERT INTO delivery_lines_1nf (
    delivery_id, delivery_date, supplier_id, supplier_name, supplier_phone,
    product_id, product_title, quantity, unit_price
)
SELECT
    r.delivery_id,
    r.delivery_date,
    r.supplier_id,
    r.supplier_name,
    r.supplier_phone,
    trim(split_part(p.item, '|', 1))::integer,
    trim(split_part(p.item, '|', 2)),
    trim(split_part(p.item, '|', 3))::integer,
    trim(split_part(p.item, '|', 4))::numeric(10, 2)
FROM raw_deliveries AS r
CROSS JOIN LATERAL string_to_table(r.items, ';') AS p(item);

-- 3. Все позиции: 5 строк
SELECT delivery_id, product_id, product_title, quantity, unit_price
FROM delivery_lines_1nf
ORDER BY delivery_id, product_id;

-- 4. Товар 201: два поступления
SELECT delivery_id, product_id, product_title, quantity, unit_price
FROM delivery_lines_1nf
WHERE product_id = 201
ORDER BY delivery_id, product_id;

-- 5. Строка - товар в поступлении; каждое поле содержит одно значение.
-- Ключ (delivery_id, product_id): много товаров в поступлении и поступлений у товара.
-- string_to_table делает строки, split_part берёт поля, :: задаёт тип, trim убирает пробелы.
-- Проектный пример: список items заменить строками товаров с delivery_id, количеством и ценой.
