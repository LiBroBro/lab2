SELECT DISTINCT shipment_date
FROM placements
WHERE packs_count > 100 
  AND weight < 20;

SELECT *
FROM products
WHERE country <> 'Россия'
  AND manufacturer NOT ILIKE '%р%'
  AND manufacturer NOT ILIKE '%r%';

SELECT 
    pl.shipment_date,
    pr.name AS product_name,
    pl.weight
INTO shipments_report
FROM placements pl
JOIN products pr ON pl.product_id = pr.product_id
WHERE pl.packs_count > 100 
  AND pl.weight < 20;

INSERT INTO shipments_report (shipment_date, product_name, weight)
SELECT 
    pl.shipment_date,
    pr.name,
    pl.weight
FROM placements pl
JOIN products pr ON pl.product_id = pr.product_id
WHERE pr.country <> 'Россия'
  AND pl.is_received = TRUE;

UPDATE shipments_report
SET shipment_date = shipment_date + INTERVAL '1 month'
WHERE EXTRACT(YEAR FROM shipment_date) = 2007;

DELETE FROM shipments_report
WHERE weight > 10;

SELECT 
    pr.name AS product_name,
    ROUND(AVG(pl.weight), 2) AS avg_weight
FROM placements pl
JOIN products pr ON pl.product_id = pr.product_id
GROUP BY pr.name;