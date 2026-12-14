SET search_path TO service_schema, public;

-- клиенты
INSERT INTO service_schema.clients (full_name, phone, email) VALUES
('Иванов Иван Иванович', '+79120000001', 'ivanov@example.com'),
('Петров Петр Петрович', '+79120000002', 'petrov@example.com'),
('Сидорова Анна Сергеевна', '+79120000003', 'sidorova@example.com'),
('Кузнецов Алексей Владимирович', '+79120000004', 'kuznetsov@example.com'),
('Смирнова Елена Дмитриевна', '+79120000005', 'smirnova@example.com'),
('Попов Максим Андреевич', '+79120000006', 'popov@example.com'),
('Васильева Ольга Игоревна', '+79120000007', 'vasilieva@example.com'),
('Соколов Дмитрий Викторович', '+79120000008', 'sokolov@example.com'),
('Михайлова Наталья Александровна', '+79120000009', 'mikhailova@example.com'),
('Новиков Роман Михайлович', '+79120000010', 'novikov@example.com'),
('Федоров Артем Николаевич', '+79120000011', 'fedorov@example.com'),
('Морозова Екатерина Юрьевна', '+79120000012', 'morozova@example.com'),
('Волков Сергей Васильевич', '+79120000013', 'volkov@example.com'),
('Алексеева Дарья Павловна', '+79120000014', 'alekseeva@example.com'),
('Лебедев Егор Олегович', '+79120000015', 'lebedev@example.com'),
('Семенова Марина Игоревна', '+79120000016', 'semenova@example.com'),
('Егоров Илья Денисович', '+79120000017', 'egorov@example.com'),
('Козлова Ирина Викторовна', '+79120000018', 'kozlova@example.com'),
('Степанов Вадим Игоревич', '+79120000019', 'stepanov@example.com'),
('Клиент Без Заказов', '+79120000020', 'noorders@example.com');

-- устройства
INSERT INTO service_schema.devices (client_id, device_type, brand, model, serial_number) VALUES
(1, 'Смартфон', 'Apple', 'iPhone 13', 'SN-IP13-001'),
(1, 'Ноутбук', 'Apple', 'MacBook Pro 16', 'SN-MBP16-002'),
(2, 'Смартфон', 'Samsung', 'Galaxy S22', 'SN-S22-003'),
(3, 'Ноутбук', 'ASUS', 'ROG Strix', 'SN-ROG-004'),
(4, 'Планшет', 'Apple', 'iPad Air 5', 'SN-IPAD-005'),
(5, 'Смартфон', 'Xiaomi', 'Redmi Note 11', 'SN-RN11-006'),
(5, 'Монитор', 'LG', '27UK850', 'SN-LG27-007'),
(6, 'Ноутбук', 'Lenovo', 'ThinkPad T14', 'SN-TP14-008'),
(7, 'Смартфон', 'Google', 'Pixel 7', 'SN-PX7-009'),
(8, 'ПК', 'Custom', 'Gaming PC i7', 'SN-PC-010'),
(9, 'Ноутбук', 'HP', 'Pavilion 15', 'SN-HP15-011'),
(10, 'Смартфон', 'Samsung', 'Galaxy A53', 'SN-A53-012'),
(11, 'Планшет', 'Samsung', 'Galaxy Tab S8', 'SN-S8-013'),
(12, 'Ноутбук', 'Dell', 'XPS 15', 'SN-XPS15-014'),
(13, 'Смартфон', 'Apple', 'iPhone 14 Pro', 'SN-IP14P-015'),
(14, 'Монитор', 'Dell', 'U2720Q', 'SN-DELL27-016'),
(15, 'Ноутбук', 'Acer', 'Aspire 5', 'SN-AC5-017'),
(16, 'Смартфон', 'OnePlus', '10 Pro', 'SN-OP10-018'),
(17, 'ПК', 'Custom', 'Office PC i3', 'SN-OFFICE-019'),
(18, 'Смартфон', 'Realme', 'GT Neo 3', 'SN-GTN3-020'),
(2, 'Планшет', 'Xiaomi', 'Pad 5', 'SN-XPAD5-021'),
(3, 'Смартфон', 'Apple', 'iPhone 11', 'SN-IP11-022'),
(6, 'Монитор', 'ASUS', 'VG248QE', 'SN-ASUS24-023'),
(8, 'Ноутбук', 'Apple', 'MacBook Air M2', 'SN-MBA2-024'),
(10, 'ПК', 'Custom', 'Workstation Ryzen 9', 'SN-WS-025'),
(12, 'Смартфон', 'Samsung', 'Galaxy Z Flip4', 'SN-FLIP4-026'),
(14, 'Смартфон', 'Xiaomi', '12T Pro', 'SN-X12T-027'),
(16, 'Ноутбук', 'MSI', 'Katana GF66', 'SN-MSI-028'),
(17, 'Планшет', 'Apple', 'iPad Pro 11', 'SN-IPPRO-029'),
(19, 'Смартфон', 'Nothing', 'Phone 1', 'SN-NP1-030');

-- сотрудники
INSERT INTO service_schema.employees (full_name, position, phone) VALUES
('Свинцицкий Алексей Васильевич', 'Преподаватель/Старший мастер', '+79001110001'),
('Петренко Игорь Николаевич', 'Мастер по ремонту ПК', '+79001110002'),
('Сидоров Олег Владимирович', 'Мастер по смартфонам', '+79001110003'),
('Ковалева Анна Андреевна', 'Приемщик заказов', '+79001110004'),
('Сотрудник Без Заказов', 'Стажер', '+79001110005');

-- каталог услуг
INSERT INTO service_schema.services (title, price) VALUES
('Диагностика устройства', 500.00),
('Замена дисплейного модуля', 4500.00),
('Замена аккумулятора', 2500.00),
('Чистка от пыли и замена термопасты', 1800.00),
('Переустановка ОС и настройка ПО', 1500.00),
('Ремонт материнской платы', 6000.00),
('Замена разъема питания', 2000.00),
('Восстановление данных', 3500.00),
('Замена клавиатуры ноутбука', 2200.00),
('Ультразвуковая чистка после залития', 3000.00);

-- заказы
INSERT INTO service_schema.orders (device_id, employee_id, status, created_at, planned_completion_date, actual_completion_date)
SELECT 
    (i % 30) + 1,
    CASE WHEN i % 5 = 0 THEN 1 WHEN i % 2 = 0 THEN 2 ELSE 3 END,
    CASE 
        WHEN i <= 20 THEN 'completed'::varchar
        WHEN i <= 35 THEN 'in_progress'::varchar
        WHEN i <= 45 THEN 'accepted'::varchar
        ELSE 'canceled'::varchar
    END,
    TIMESTAMPTZ '2026-11-01 10:00:00+05' + (i || ' days')::interval,
    DATE '2026-11-05' + (i || ' days')::interval,
    CASE 
        WHEN i <= 20 THEN TIMESTAMPTZ '2026-11-04 15:00:00+05' + (i || ' days')::interval 
        ELSE NULL 
    END
FROM generate_series(1, 50) AS i;

-- позиции заказов
INSERT INTO service_schema.order_items (order_id, service_id, quantity, price)
SELECT 
    o.order_id,
    s1.service_id,
    1,
    s1.price
FROM service_schema.orders o
JOIN service_schema.services s1 ON s1.service_id = ((o.order_id - 1) % 10) + 1
UNION ALL
SELECT 
    o.order_id,
    s2.service_id,
    1,
    s2.price
FROM service_schema.orders o
JOIN service_schema.services s2 ON s2.service_id = (o.order_id % 10) + 1;