# Учебная практика УП 11.01 · Сервисный центр
## описание проекта
проектирование, реализация, наполнение, оптимизация и администрирование реляционной базы данных сервисного центра по ремонту техники в СУБД PostgreSQL.

## стек технологий
- **СУБД:** PostgreSQL 15+
- **инструменты:** pgAdmin 4 / DBeaver / psql
- **моделирование:** draw.io

## порядок развёртывания проекта

1. **создание базы данных:**
   Выполнить скрипт `sql/01_create_database.sql` от имени администратора СУБД.

2. **создание схемы и таблиц:**
   Подключиться к базе `service_center_db` и выполнить `sql/02_schema.sql`.

3. **заполнение демонстрационными данными:**
   Выполнить скрипт `sql/03_seed.sql`.

4. **выполнение базовых запросов и транзакций:**
   скрипты `sql/04_queries.sql` и `sql/05_dml_transactions.sql`.

5. **генерация нагрузочных данных и индексация:**
   - выполнить `sql/06_benchmark_data.sql` (наполнение до 10 000+ заказов).
   - выполнить `sql/07_indexes.sql` (создание индексов I01–I03).

6. **настройка прав доступа:**
   выполнить `sql/08_roles.sql`.

7. **резервное копирование и восстановление:**
   ```bash
   pg_dump -U postgres -d service_center_db -F c -f backup/database.dump
   psql -U postgres -c "CREATE DATABASE service_center_test;"
   pg_restore -U postgres -d service_center_test -v backup/database.dump

8. **Полная проверка**
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/01_create_database.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/02_schema.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/03_seed.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/04_queries.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/05_dml_transactions.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/06_benchmark_data.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/07_indexes.sql
   psql -U postgres -d service_center_db -v ON_ERROR_STOP=1 -f sql/08_roles.sql