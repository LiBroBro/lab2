-- 1. Выбрать даты, в которые за один раз было отгружено более 100 упаковок весом менее 20 кг.
SELECT DISTINCT shipment_date
FROM placement
WHERE packages_count > 100 
  AND weight < 20;

-- 2. Выбрать товар, произведенный за рубежом, у которого в названии производителя нет буквы «Р».
SELECT *
FROM products
WHERE country <> 'Россия'
  AND manufacturer NOT ILIKE '%р%'
  AND manufacturer NOT ILIKE '%r%';

-- 3. Создать таблицу, содержащую данные 1 запроса с указанием названия товара.
DROP TABLE IF EXISTS shipments_report;

SELECT DISTINCT
    pl.shipment_date,
    pr.name AS product_name
INTO shipments_report
FROM placement pl
JOIN products pr ON pl.product_id = pr.product_id
WHERE pl.packages_count > 100 
  AND pl.weight < 20;

-- 4. Добавить в созданную таблицу даты приема зарубежного товара.
INSERT INTO shipments_report (shipment_date, product_name)
SELECT 
    pl.shipment_date,
    pr.name
FROM placement pl
JOIN products pr ON pl.product_id = pr.product_id
WHERE pr.country <> 'Россия'
  AND pl.is_received = TRUE;

-- 5. В созданной таблице для всех товаров, отгруженных в 2007 году, изменить дату на месяц вперед.
UPDATE shipments_report
SET shipment_date = shipment_date + INTERVAL '1 month'
WHERE EXTRACT(YEAR FROM shipment_date) = 2007;

-- 6. Удалить из созданной таблицы весь товар весом больше 10 кг.
DELETE FROM shipments_report
WHERE product_name IN (
    SELECT pr.name
    FROM products pr
    JOIN placement pl ON pr.product_id = pl.product_id
    WHERE pl.weight > 10
);

-- 7. Посчитать средний вес отгрузок на склад для каждого наименования товара.
SELECT 
    pr.name AS product_name,
    ROUND(AVG(pl.weight), 2) AS avg_weight
FROM products pr
LEFT JOIN placement pl ON pr.product_id = pl.product_id
GROUP BY pr.name
ORDER BY pr.name;
