SET search_path TO service_schema, public;

-- Q01: активные заказы за заданный период с сортировкой по дате
SELECT order_id, device_id, status, created_at, planned_completion_date
FROM service_schema.orders
WHERE status IN ('accepted', 'in_progress')
  AND created_at BETWEEN '2026-12-01' AND '2026-12-14'
ORDER BY created_at DESC;

-- Q02: поиск клиента или устройства по части наименования
SELECT c.full_name, c.phone, d.brand, d.model, d.serial_number
FROM service_schema.clients c
JOIN service_schema.devices d ON c.client_id = d.client_id
WHERE c.full_name ILIKE '%Иван%' OR d.brand ILIKE '%Apple%';

-- Q03: вывод заказов с полными данными клиента, устройства и мастера
SELECT 
    o.order_id,
    c.full_name AS client_name,
    d.brand || ' ' || d.model AS device_info,
    e.full_name AS employee_name,
    o.status,
    o.created_at
FROM service_schema.orders o
JOIN service_schema.devices d ON o.device_id = d.device_id
JOIN service_schema.clients c ON d.client_id = c.client_id
LEFT JOIN service_schema.employees e ON o.employee_id = e.employee_id;

-- Q04: вывод всех клиентов с количеством заказов (включая клиентов без заказов)
SELECT 
    c.client_id,
    c.full_name,
    COUNT(o.order_id) AS total_orders
FROM service_schema.clients c
LEFT JOIN service_schema.devices d ON c.client_id = d.client_id
LEFT JOIN service_schema.orders o ON d.device_id = o.device_id
GROUP BY c.client_id, c.full_name
ORDER BY total_orders DESC;

-- Q05: расчет стоимости каждого заказа
SELECT 
    o.order_id,
    o.status,
    SUM(oi.quantity * oi.price) AS total_cost
FROM service_schema.orders o
JOIN service_schema.order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.status
ORDER BY o.order_id;

-- Q06: мастера с >=3 выполненными заказами
SELECT 
    e.employee_id,
    e.full_name,
    COUNT(o.order_id) AS completed_orders_count
FROM service_schema.employees e
JOIN service_schema.orders o ON e.employee_id = o.employee_id
WHERE o.status = 'completed'
GROUP BY e.employee_id, e.full_name
HAVING COUNT(o.order_id) >= 3;

-- Q07: заказы выше средней стоимости
WITH order_totals AS (
    SELECT order_id, SUM(quantity * price) AS total_sum
    FROM service_schema.order_items
    GROUP BY order_id
)
SELECT order_id, total_sum
FROM order_totals
WHERE total_sum > (SELECT AVG(total_sum) FROM order_totals)
ORDER BY total_sum DESC;

-- Q08: просроченные незавершенные заказы
SELECT order_id, device_id, employee_id, status, planned_completion_date
FROM service_schema.orders
WHERE status IN ('accepted', 'in_progress')
  AND planned_completion_date < CURRENT_DATE;

-- Q09: ТОП-5 востребованных услуг
SELECT 
    s.service_id,
    s.title,
    SUM(oi.quantity) AS total_rendered
FROM service_schema.services s
JOIN service_schema.order_items oi ON s.service_id = oi.service_id
GROUP BY s.service_id, s.title
ORDER BY total_rendered DESC
LIMIT 5;

-- Q10: корректная месячная сводка по заказам и выручке (без дублирования строк заказов)
WITH order_costs AS (
    SELECT 
        order_id,
        SUM(quantity * price) AS total_sum
    FROM service_schema.order_items
    GROUP BY order_id
)
SELECT 
    COUNT(o.order_id) AS total_month_orders,
    COUNT(*) FILTER (WHERE o.status = 'completed') AS completed_count,
    COUNT(*) FILTER (WHERE o.status = 'in_progress') AS in_progress_count,
    COUNT(*) FILTER (WHERE o.status = 'accepted') AS accepted_count,
    COUNT(*) FILTER (WHERE o.status = 'canceled') AS canceled_count,
    COALESCE(SUM(oc.total_sum) FILTER (WHERE o.status = 'completed'), 0) AS completed_revenue
FROM service_schema.orders o
LEFT JOIN order_costs oc ON o.order_id = oc.order_id
WHERE o.created_at >= '2026-11-01' AND o.created_at < '2026-12-01';