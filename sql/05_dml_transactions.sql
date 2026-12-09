SET search_path TO service_schema, public;

-- D01: Создать заказ и связанные позиции услуг в одной транзакции с COMMIT
BEGIN;

INSERT INTO service_schema.orders (device_id, employee_id, status, planned_completion_date)
VALUES (1, 1, 'accepted', CURRENT_DATE + INTERVAL '3 days')
RETURNING order_id;

-- Предполагаем созданный order_id = 51 (или текущий из CURRVAL)
INSERT INTO service_schema.order_items (order_id, service_id, quantity, price)
VALUES 
    (currval('service_schema.orders_order_id_seq'), 1, 1, 500.00),
    (currval('service_schema.orders_order_id_seq'), 3, 1, 2500.00);

COMMIT;

-- D02: Изменить статус заказа и связанные с завершением поля
UPDATE service_schema.orders
SET status = 'completed',
    actual_completion_date = CURRENT_TIMESTAMP
WHERE order_id = 51;

-- D03: Удалить специально добавленную тестовую запись с соблюдением ссылочной целостности
BEGIN;

-- Сначала удаляем связанные позиции
DELETE FROM service_schema.order_items 
WHERE order_id = 51;

-- Затем сам заказ
DELETE FROM service_schema.orders 
WHERE order_id = 51;

COMMIT;

-- D04: Выполнить изменение в транзакции с ROLLBACK и подтвердить сохранение данных
BEGIN;

UPDATE service_schema.services
SET price = price * 2
WHERE service_id = 1;

-- Откатываем транзакцию
ROLLBACK;

-- Проверка: цена осталась прежней
SELECT service_id, title, price 
FROM service_schema.services 
WHERE service_id = 1;