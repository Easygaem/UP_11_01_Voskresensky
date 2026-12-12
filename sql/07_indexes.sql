SET search_path TO service_schema, public;

CREATE INDEX IF NOT EXISTS idx_orders_device_id 
ON service_schema.orders (device_id);

CREATE INDEX IF NOT EXISTS idx_orders_created_at 
ON service_schema.orders (created_at);

CREATE INDEX IF NOT EXISTS idx_orders_status_created_at 
ON service_schema.orders (status, created_at DESC);

ANALYZE service_schema.orders;
ANALYZE service_schema.order_items;