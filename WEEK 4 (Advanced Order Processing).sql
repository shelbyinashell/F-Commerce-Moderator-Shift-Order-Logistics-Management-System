USE fcommerce_db;

-- Cancel Order
UPDATE orders
SET status = 'CANCELLED'
WHERE order_id = 2;
-- View Order Status
SELECT invoice_no, status
FROM orders;

-- Order Summary Report
SELECT
    invoice_no,
    total_amount,
    delivery_charge,
    status
FROM orders;

-- Final Order Testing
SELECT
    COUNT(*) AS total_orders,
    SUM(status = 'CANCELLED') AS cancelled_orders,
    SUM(status = 'CONFIRMED') AS confirmed_orders,
    SUM(total_amount) AS total_sales
FROM orders;
