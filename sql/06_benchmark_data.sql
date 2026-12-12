SET search_path TO service_schema, public;

INSERT INTO service_schema.orders (device_id, employee_id, status, created_at, planned_completion_date, actual_completion_date)
SELECT 
    (i % 30) + 1 AS device_id,
    CASE WHEN i % 5 = 0 THEN 1 WHEN i % 2 = 0 THEN 2 ELSE 3 END AS employee_id,
    CASE 
        WHEN i % 4 = 0 THEN 'completed'::varchar
        WHEN i % 4 = 1 THEN 'in_progress'::varchar
        WHEN i % 4 = 2 THEN 'accepted'::varchar
        ELSE 'canceled'::varchar
    END AS status,
    TIMESTAMPTZ '2025-01-01 08:00:00+05' + (i || ' minutes')::interval AS created_at,
    DATE '2025-01-02' + ((i % 300) || ' days')::interval AS planned_completion_date,
    CASE 
        WHEN i % 4 = 0 THEN TIMESTAMPTZ '2025-01-02 12:00:00+05' + (i || ' minutes')::interval 
        ELSE NULL 
    END AS actual_completion_date
FROM generate_series(51, 10050) AS i;

INSERT INTO service_schema.order_items (order_id, service_id, quantity, price)
SELECT 
    o.order_id,
    s.service_id,
    (o.order_id % 3) + 1 AS quantity,
    s.price
FROM service_schema.orders o
JOIN service_schema.services s ON s.service_id = ((o.order_id % 10) + 1)
WHERE o.order_id > 50;

ANALYZE service_schema.orders;
ANALYZE service_schema.order_items;