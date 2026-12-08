# словарь данных
## 1. Таблица `clients` (Клиенты)
Хранит персональные данные клиентов сервисного центра.

| Имя столбца  | Тип данных    | Ограничения                          | Описание                                  |
| :----------- | :------------ | :----------------------------------- | :---------------------------------------- |
| `client_id`  | `BIGSERIAL`   | PRIMARY KEY                          | Уникальный идентификатор клиента          |
| `full_name`  | `VARCHAR(150)`| NOT NULL                             | ФИО клиента                               |
| `phone`      | `VARCHAR(20)` | NOT NULL, UNIQUE                     | Номер телефона                            |
| `email`      | `VARCHAR(100)`| UNIQUE                               | Электронная почта                         |
| `created_at` | `TIMESTAMPTZ` | DEFAULT CURRENT_TIMESTAMP, NOT NULL  | Дата и время регистрации                  |
---
## 2. Таблица `devices` (Устройства)
Хранит сведения об устройствах, принадлежащих клиентам.
| Имя столбца    | Тип данных    | Ограничения                                         | Описание                                  |
| :------------- | :------------ | :-------------------------------------------------- | :---------------------------------------- |
| `device_id`    | `BIGSERIAL`   | PRIMARY KEY                                         | Уникальный идентификатор устройства       |
| `client_id`    | `BIGINT`      | FK (clients.client_id) ON DELETE CASCADE, NOT NULL | Владелец устройства                       |
| `device_type`  | `VARCHAR(50)` | NOT NULL                                            | Тип техники (смартфон, ноутбук и т.д.)    |
| `brand`        | `VARCHAR(50)` | NOT NULL                                            | Производитель/Бренд                       |
| `model`        | `VARCHAR(50)` | NOT NULL                                            | Модель устройства                         |
| `serial_number`| `VARCHAR(100)`| UNIQUE                                              | Серийный номер                            |
---
## 3. Таблица `employees` (Сотрудники)
Хранит информацию о сотрудниках сервисного центра.
| Имя столбца   | Тип данных    | Ограничения                          | Описание                                  |
| :------------ | :------------ | :----------------------------------- | :---------------------------------------- |
| `employee_id` | `BIGSERIAL`   | PRIMARY KEY                          | Уникальный идентификатор сотрудника       |
| `full_name`   | `VARCHAR(150)`| NOT NULL                             | ФИО сотрудника                            |
| `position`    | `VARCHAR(50)` | NOT NULL                             | Должность (мастер, приёмщик)              |
| `phone`       | `VARCHAR(20)` | NOT NULL                             | Контактный телефон                        |
---
## 4. Таблица `services` (Каталог услуг)
Каталог предоставляемых сервисных услуг и их текущих цен.
| Имя столбца  | Тип данных     | Ограничения                          | Описание                                  |
| :----------- | :------------- | :----------------------------------- | :---------------------------------------- |
| `service_id` | `BIGSERIAL`    | PRIMARY KEY                          | Уникальный идентификатор услуги           |
| `title`      | `VARCHAR(150)` | NOT NULL, UNIQUE                     | Наименование услуги                       |
| `price`      | `NUMERIC(10,2)`| NOT NULL, CHECK (price >= 0)         | Текущая стоимость услуги                  |
---
## 5. Таблица `orders` (Заказы)
Информация о заказах на ремонт устройств.
| Имя столбца              | Тип данных    | Ограничения |Описание |
| :----------------------- | :-----------  | :----------------------------------------------------------------------------------------- | :----------------------------- |
| `order_id`               | `BIGSERIAL`   | PRIMARYKEY                                                                                 | Уникальный идентификатор заказа|
| `device_id`              | `BIGINT`      | FK (devices.device_id) ON DELETE RESTRICT, NOT NULL                                        | Обслуживаемое устройство       |
| `employee_id`            | `BIGINT`      | FK (employees.employee_id) ON DELETE SET NULL                                              | Ответственный сотрудник        |
| `status`                 | `VARCHAR(20)` | DEFAULT 'accepted', CHECK (status IN ('accepted', 'in_progress', 'completed', 'canceled')) | Статус заказа                  |
| `created_at`             | `TIMESTAMPTZ` | DEFAULT CURRENT_TIMESTAMP, NOT NULL                                                        | Дата и время приёма заказа     |
| `planned_completion_date`| `DATE`        | NULL  | Планируемая дата |
| `actual_completion_date` | `TIMESTAMPTZ` | NULL | Фактическая дата завершения |
---
## 6. Таблица `order_items` (Позиции заказов)
Промежуточная таблица для связи M:N между заказами и услугами.
| Имя столбца  | Тип данных     | Ограничения                                                        | Описание |
| `order_id`   | `BIGINT`       | FK (orders.order_id) ON DELETE CASCADE, PRIMARY KEY (часть 1)      |Заказ |
| `service_id` | `BIGINT`       | FK (services.service_id) ON DELETE RESTRICT, PRIMARY KEY (часть 2) | Оказываемая услуга |
| `quantity`   | `INT`          | DEFAULT 1, CHECK (quantity > 0)                                    | Количество оказанных услуг |
| `price`      | `NUMERIC(10,2)`| NOT NULL, CHECK (price >= 0)                                       | Фиксированная стоимость на момент заказа  |