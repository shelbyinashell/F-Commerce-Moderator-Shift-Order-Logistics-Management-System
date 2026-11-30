USE fcommerce_db;

-- Orders Table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_no VARCHAR(30) UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    moderator_id INT NOT NULL,
    channel ENUM('FACEBOOK', 'INSTAGRAM', 'WHATSAPP') NOT NULL,
    zone_id INT NOT NULL,
    delivery_address VARCHAR(255) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    delivery_charge DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('PENDING', 'CONFIRMED', 'PROCESSING', 'CANCELLED')
        DEFAULT 'PENDING',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (moderator_id) REFERENCES users(user_id),
    FOREIGN KEY (zone_id) REFERENCES delivery_zones(zone_id)
);
-- View Orders
SELECT * FROM orders;

-- Order Items Table
CREATE TABLE order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    line_total DECIMAL(10,2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
-- View Order Items
SELECT * FROM order_items;

-- Place Order
INSERT INTO orders
(invoice_no, customer_id, moderator_id, channel, zone_id,
 delivery_address, delivery_charge, total_amount)
VALUES
('INV-001', 1, 2, 'FACEBOOK', 1,
 'GEC Circle, Chattogram', 80, 1000);
-- View Order
SELECT * FROM orders;

-- Add Order Items
INSERT INTO order_items (order_id, product_name, quantity, unit_price)
VALUES
(1, 'Phone Cover', 2, 460);
-- View Order Items
SELECT * FROM order_items;

-- Calculate Order Total
UPDATE orders o
SET total_amount = delivery_charge + (
    SELECT SUM(line_total)
    FROM order_items
    WHERE order_id = o.order_id
)
WHERE order_id = 1;
-- View Order Total
SELECT order_id, invoice_no, delivery_charge, total_amount
FROM orders
WHERE order_id = 1;

-- Outside Ctg Order
INSERT INTO orders
(invoice_no, customer_id, moderator_id, channel, zone_id,
 delivery_address, delivery_charge, total_amount)
VALUES
('INV-002', 2, 3, 'INSTAGRAM', 2,
 'Dhaka, Bangladesh', 130, 0);
-- View Orders
SELECT order_id, invoice_no, delivery_charge, total_amount, status
FROM orders;

-- Add Second Order Items
INSERT INTO order_items (order_id, product_name, quantity, unit_price)
VALUES
(2, 'Premium Phone Cover', 1, 750),
(2, 'Phone Charm', 2, 150);
-- View Order Items
SELECT * FROM order_items
WHERE order_id = 2;

-- Update Second Order Total
UPDATE orders
SET total_amount = (
    SELECT SUM(line_total)
    FROM order_items
    WHERE order_id = 2
) + delivery_charge
WHERE order_id = 2;
-- View Second Order
SELECT order_id, invoice_no, delivery_charge, total_amount
FROM orders
WHERE order_id = 2;

-- Update Order Status
UPDATE orders
SET status = 'CONFIRMED'
WHERE order_id = 1;
-- View Order Status
SELECT order_id, invoice_no, status
FROM orders;

-- Order Details Report
SELECT
    o.invoice_no,
    c.full_name AS customer,
    u.full_name AS moderator,
    o.channel,
    o.total_amount,
    o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN users u ON o.moderator_id = u.user_id;

-- Order Summary
SELECT
    status,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_sales
FROM orders
GROUP BY status;
-- Final Order Verification
SELECT
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM order_items) AS total_items,
    (SELECT SUM(total_amount) FROM orders) AS total_sales;