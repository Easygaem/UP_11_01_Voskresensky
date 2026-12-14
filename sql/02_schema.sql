CREATE SCHEMA IF NOT EXISTS service_schema;
SET search_path TO service_schema, public;

DROP TABLE IF EXISTS service_schema.order_items CASCADE;
DROP TABLE IF EXISTS service_schema.orders CASCADE;
DROP TABLE IF EXISTS service_schema.services CASCADE;
DROP TABLE IF EXISTS service_schema.employees CASCADE;
DROP TABLE IF EXISTS service_schema.devices CASCADE;
DROP TABLE IF EXISTS service_schema.clients CASCADE;

CREATE TABLE service_schema.clients (
    client_id   BIGSERIAL PRIMARY KEY,
    full_name   VARCHAR(150) NOT NULL,
    phone       VARCHAR(20) NOT NULL UNIQUE,
    email       VARCHAR(100) UNIQUE,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE service_schema.devices (
    device_id     BIGSERIAL PRIMARY KEY,
    client_id     BIGINT NOT NULL REFERENCES service_schema.clients(client_id) ON DELETE CASCADE,
    device_type   VARCHAR(50) NOT NULL,
    brand         VARCHAR(50) NOT NULL,
    model         VARCHAR(50) NOT NULL,
    serial_number VARCHAR(100) UNIQUE
);

CREATE TABLE service_schema.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    full_name   VARCHAR(150) NOT NULL,
    position    VARCHAR(50) NOT NULL,
    phone       VARCHAR(20) NOT NULL
);

CREATE TABLE service_schema.services (
    service_id  BIGSERIAL PRIMARY KEY,
    title       VARCHAR(150) NOT NULL UNIQUE,
    price       NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE service_schema.orders (
    order_id                BIGSERIAL PRIMARY KEY,
    device_id               BIGINT NOT NULL REFERENCES service_schema.devices(device_id) ON DELETE RESTRICT,
    employee_id             BIGINT REFERENCES service_schema.employees(employee_id) ON DELETE SET NULL,
    status                  VARCHAR(20) NOT NULL DEFAULT 'accepted' CHECK (status IN ('accepted', 'in_progress', 'completed', 'canceled')),
    created_at              TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    planned_completion_date DATE,
    actual_completion_date  TIMESTAMPTZ,
    CONSTRAINT chk_orders_completed_date CHECK (
        (status = 'completed' AND actual_completion_date IS NOT NULL) OR (status <> 'completed')
    )
);

CREATE TABLE service_schema.order_items (
    order_id   BIGINT NOT NULL REFERENCES service_schema.orders(order_id) ON DELETE CASCADE,
    service_id BIGINT NOT NULL REFERENCES service_schema.services(service_id) ON DELETE RESTRICT,
    quantity   INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    price      NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    PRIMARY KEY (order_id, service_id)
);