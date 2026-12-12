SET search_path TO service_schema, public;

DROP ROLE IF EXISTS service_operator;
DROP ROLE IF EXISTS service_viewer;

CREATE ROLE service_operator WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
CREATE ROLE service_viewer WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;

REVOKE ALL ON SCHEMA service_schema FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA service_schema FROM PUBLIC;

GRANT CONNECT ON DATABASE service_center_db TO service_viewer;
GRANT USAGE ON SCHEMA service_schema TO service_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA service_schema TO service_viewer;

GRANT CONNECT ON DATABASE service_center_db TO service_operator;
GRANT USAGE ON SCHEMA service_schema TO service_operator;

GRANT SELECT ON ALL TABLES IN SCHEMA service_schema TO service_operator;

GRANT INSERT, UPDATE ON TABLE 
    service_schema.orders, 
    service_schema.order_items, 
    service_schema.clients, 
    service_schema.devices 
TO service_operator;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA service_schema TO service_operator;