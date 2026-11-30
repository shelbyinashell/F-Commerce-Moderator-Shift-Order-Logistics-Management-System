USE fcommerce_db;

-- Total Sales Report
SELECT
    COUNT(*) AS total_orders,
    SUM(status <> 'CANCELLED') AS successful_orders,
    SUM(CASE WHEN status <> 'CANCELLED' THEN total_amount ELSE 0 END) AS total_revenue
FROM orders;

-- Monthly Sales Report
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_sales
FROM orders
WHERE status <> 'CANCELLED'
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

-- Moderator Performance Report
SELECT
    u.full_name AS moderator,
    COUNT(o.order_id) AS total_orders,
    SUM(CASE WHEN o.status <> 'CANCELLED' THEN o.total_amount ELSE 0 END) AS total_sales
FROM users u
LEFT JOIN orders o ON u.user_id = o.moderator_id
WHERE u.role_id = 2
GROUP BY u.user_id, u.full_name;

-- Courier Performance Report
SELECT
    c.courier_name,
    COUNT(s.shipment_id) AS total_shipments,
    SUM(s.shipment_status = 'DELIVERED') AS delivered_shipments
FROM courier_partners c
LEFT JOIN shipments s ON c.courier_id = s.courier_id
GROUP BY c.courier_id, c.courier_name;

-- Dashboard Summary
SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM shipments) AS total_shipments,
    (SELECT SUM(total_amount) FROM orders WHERE status <> 'CANCELLED') AS total_revenue,
    (SELECT COUNT(*) FROM shipments WHERE shipment_status = 'DELIVERED') AS delivered_orders;