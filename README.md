# Учебная практика УП 11.01 · Сервисный центр

## Описание проекта
Проектирование, физическая реализация, наполнение, алгоритмическая оптимизация, администрирование и защита реляционной базы данных сервисного центра по ремонту техники в СУБД PostgreSQL.

## Стек технологий
- **СУБД:** PostgreSQL 15+
- **Инструменты администрирования:** DBeaver / pgAdmin 4 / psql
- **Моделирование:** draw.io / draw.dev
- **Система контроля версий:** Git / GitHub

## Структура репозитория
- `design/` — ER-диаграмма в нотации Crow's Foot (`erd.png`) и словарь данных (`data_dictionary.md`).
- `sql/` — Полный комплект из 8 SQL-скриптов DDL, DML, аналитических выборок Q01–Q10, транзакционных сценариев D01–D04, нагрузочных данных, индексов и прав доступа.
- `evidence/` — Замеры планов выполнения запросов `EXPLAIN (ANALYZE, BUFFERS)` до и после индексации (`plans_before.txt`, `plans_after.txt`) и протокол проверок (`acceptance.md`).
- `backup/` — Бинарный дамп структуры и данных СУБД (`database.dump`).
- `report/` — Текстовый отчёт по учебной практике.

---

## Порядок развёртывания и выполнения проекта

Для развёртывания базы данных на чистом экземпляре PostgreSQL выполните SQL-скрипты строго в указанном порядке:

```bash
# 1. Создание базы данных (выполняется в служебном подключении от имени postgres)
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f sql/01_create_database.sql

# 2. Создание пользовательской схемы service_schema, 6 таблиц, PK, FK и CHECK-ограничений
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/02_schema.sql

# 3. Первичное наполнение демонстрационными данными (20 клиентов, 30 устройств, 5 сотрудников, 10 услуг, 50 заказов, 100 позиций)
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/03_seed.sql

# 4. Выполнение обязательных аналитических SQL-запросов Q01–Q10 (Q10 выполнен через CTE без дублирования строк)
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/04_queries.sql

# 5. Выполнение транзакций D01–D04 (атомарное добавление, изменение, удаление и откат ROLLBACK)
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/05_dml_transactions.sql

# 6. Генерация нагрузочного массива данных (доведение количества заказов до 10 000+)
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/06_benchmark_data.sql

# 7. Создание 3 дополнительных индексов I01–I03 и обновление статистики ANALYZE
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/07_indexes.sql

# 8. Настройка ролевой модели безопасности и прав доступа
psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/08_roles.sql
```

---

## Проверка исправлений и ролевой модели

### 1. Проверка прав доступа ролей
- **`service_viewer` (Наблюдатель):** Имеет доступ исключительно к чтению всех таблиц (`SELECT`).
- **`service_operator` (Оператор):** Имеет права чтения, а также вставки и обновления (`INSERT`, `UPDATE`) **строго в таблицы `orders` и `order_items`**. Права на изменение справочников (`clients`, `devices`, `services`), а также операции `DELETE` и DDL у роли отсутствуют.

```bash
# Проверка запрета на изменение справочника клиентов под ролью оператора (вернёт ERROR: permission denied for table clients)
psql -h localhost -U service_operator -d service_center_db -c "UPDATE service_schema.clients SET full_name = 'Test' WHERE client_id = 1;"

# Проверка разрешения на добавление заказа под ролью оператора (выполнится успешно)
psql -h localhost -U service_operator -d service_center_db -c "INSERT INTO service_schema.orders (device_id, status) VALUES (1, 'accepted');"
```

### 2. Проверка бизнес-ограничения завершённого заказа
В схеме `service_schema.orders` реализовано проверочное ограничение `chk_orders_completed_date`, гарантирующее наличие даты фактического завершения (`actual_completion_date`) у всех заказов в статусе `completed`:

```bash
# Попытка создать завершённый заказ без даты фактического завершения (вернёт ERROR: new row for relation "orders" violates check constraint "chk_orders_completed_date")
psql -U postgres -d service_center_db -c "INSERT INTO service_schema.orders (device_id, status, actual_completion_date) VALUES (1, 'completed', NULL);"
```

---

## Резервное копирование и восстановление

В директории `backup/` находится бинарный файл резервной копии `database.dump`, сформированный утилитой `pg_dump` в пользовательском формате (`custom`).

### 1. Создание бинарного дампа:
```bash
pg_dump -U postgres -d service_center_db -F c -b -v -f backup/database.dump
```

### 2. Восстановление в тестовую базу данных `service_center_test`:
```bash
# Создание пустой тестовой базы данных
psql -U postgres -c "CREATE DATABASE service_center_test;"

# Восстановление структуры, данных, индексов и ограничений из дампа
pg_restore -U postgres -d service_center_test -v backup/database.dump

# Проверка количества восстановленных записей в тестовой БД (должно быть не менее 10 050 заказов)
psql -U postgres -d service_center_test -c "SELECT COUNT(*) FROM service_schema.orders;"