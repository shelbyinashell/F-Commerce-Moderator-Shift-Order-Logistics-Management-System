USE fcommerce_db;

-- View All Tables
SHOW TABLES;

-- Check Table Records
SELECT 'roles' AS table_name, COUNT(*) AS total FROM roles
UNION ALL
SELECT 'users', COUNT(*) FROM users
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'delivery_zones', COUNT(*) FROM delivery_zones
UNION ALL
SELECT 'courier_partners', COUNT(*) FROM courier_partners
UNION ALL
SELECT 'shift_logs', COUNT(*) FROM shift_logs
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'shipments', COUNT(*) FROM shipments;

-- Order and Delivery Verification
SELECT
    o.invoice_no,
    c.full_name AS customer,
    u.full_name AS moderator,
    cp.courier_name,
    o.total_amount,
    o.status AS order_status,
    s.shipment_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN users u ON o.moderator_id = u.user_id
LEFT JOIN shipments s ON o.order_id = s.order_id
LEFT JOIN courier_partners cp ON s.courier_id = cp.courier_id;

-- Delivery Charge Verification
SELECT
    o.invoice_no,
    z.zone_name,
    o.delivery_charge,
    z.delivery_charge AS expected_charge,
    CASE
        WHEN o.delivery_charge = z.delivery_charge THEN 'CORRECT'
        ELSE 'INCORRECT'
    END AS charge_status
FROM orders o
JOIN delivery_zones z ON o.zone_id = z.zone_id;

-- Order Amount Verification
SELECT
    o.invoice_no,
    SUM(oi.line_total) AS product_total,
    o.delivery_charge,
    o.total_amount,
    SUM(oi.line_total) + o.delivery_charge AS calculated_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.invoice_no, o.delivery_charge, o.total_amount;

-- Final Project Summary
SELECT
    (SELECT COUNT(*) FROM users) AS total_users,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM order_items) AS total_items,
    (SELECT COUNT(*) FROM shipments) AS total_shipments,
    (SELECT SUM(total_amount) FROM orders WHERE status <> 'CANCELLED') AS successful_sales;