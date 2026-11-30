USE fcommerce_db;

-- Delivery Status Options
ALTER TABLE orders
MODIFY status ENUM(
    'PENDING', 'CONFIRMED', 'PROCESSING',
    'SHIPPED', 'DELIVERED', 'CANCELLED'
) DEFAULT 'PENDING';

-- Shipments Table
CREATE TABLE shipments (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    courier_id INT NOT NULL,
    tracking_number VARCHAR(50) UNIQUE,
    shipment_status ENUM('ASSIGNED', 'PICKED_UP', 'IN_TRANSIT', 'DELIVERED')
        DEFAULT 'ASSIGNED',
    shipped_at DATETIME,
    delivered_at DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (courier_id) REFERENCES courier_partners(courier_id)
);

-- Assign Courier
INSERT INTO shipments
(order_id, courier_id, tracking_number)
VALUES
(1, 1, 'PATHAO-INV001');
-- View Shipment
SELECT * FROM shipments;

-- Update Shipment Status
UPDATE shipments
SET shipment_status = 'PICKED_UP',
    shipped_at = NOW()
WHERE shipment_id = 1;
-- View Shipment
SELECT * FROM shipments;

-- Mark Shipment as Delivered
UPDATE shipments
SET shipment_status = 'DELIVERED',
    delivered_at = NOW()
WHERE shipment_id = 1;

UPDATE orders
SET status = 'DELIVERED'
WHERE order_id = 1;

-- View Delivery Status
SELECT
    o.invoice_no,
    s.tracking_number,
    s.shipment_status,
    o.status
FROM orders o
JOIN shipments s ON o.order_id = s.order_id;

-- Delivery Report
SELECT
    o.invoice_no,
    c.courier_name,
    s.tracking_number,
    s.shipment_status,
    o.delivery_charge
FROM shipments s
JOIN orders o ON s.order_id = o.order_id
JOIN courier_partners c ON s.courier_id = c.courier_id;

-- Final Delivery Testing
SELECT
    COUNT(*) AS total_shipments,
    SUM(shipment_status = 'DELIVERED') AS delivered_shipments,
    SUM(shipment_status = 'IN_TRANSIT') AS in_transit_shipments
FROM shipments;