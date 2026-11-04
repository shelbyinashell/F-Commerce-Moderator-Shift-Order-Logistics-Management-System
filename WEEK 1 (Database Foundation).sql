CREATE DATABASE fcommerce_db;
SHOW DATABASES;

-- Roles Table
USE fcommerce_db;
CREATE TABLE roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(30) UNIQUE NOT NULL
);
-- Sample Data
INSERT INTO roles (role_name)
VALUES ('Owner'), ('Moderator');
SELECT * FROM roles;
-- View Roles
SELECT * FROM roles;

-- Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    phone VARCHAR(20),
    role_id INT NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
);
-- Sample Data
INSERT INTO users (full_name, username, phone, role_id)
VALUES
('Business Owner', 'owner01', '01811111111', 1),
('Moderator One', 'mod01', '01822222222', 2),
('Moderator Two', 'mod02', '01833333333', 2);
-- View Users
SELECT * FROM users;

-- Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Sample Data
INSERT INTO customers (full_name, phone, email)
VALUES
('Rahim Ahmed', '01911111111', 'rahim@gmail.com'),
('Karim Hasan', '01922222222', 'karim@gmail.com'),
('Nusrat Jahan', '01933333333', 'nusrat@gmail.com');
-- View Customers
SELECT * FROM customers;

-- Delivery Zones Table
CREATE TABLE delivery_zones (
    zone_id INT AUTO_INCREMENT PRIMARY KEY,
    zone_name VARCHAR(50) UNIQUE NOT NULL,
    delivery_charge DECIMAL(10,2) NOT NULL,
    min_delivery_days INT NOT NULL,
    max_delivery_days INT NOT NULL
);
-- Sample Data
INSERT INTO delivery_zones
(zone_name, delivery_charge, min_delivery_days, max_delivery_days)
VALUES
('Inside Ctg', 80, 1, 2),
('Outside Ctg', 130, 2, 3);
-- View Delivery Zones
SELECT * FROM delivery_zones;

-- Courier Partners Table
CREATE TABLE courier_partners (
    courier_id INT AUTO_INCREMENT PRIMARY KEY,
    courier_name VARCHAR(50) UNIQUE NOT NULL,
    contact_phone VARCHAR(20),
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE'
);
-- Sample Data
INSERT INTO courier_partners (courier_name, contact_phone)
VALUES
('Pathao', '09678100800'),
('Steadfast', '09678200000'),
('RedX', '09610007339');
-- View Courier Partners
SELECT * FROM courier_partners;

-- View All Tables
SHOW TABLES;
-- Count Records
SELECT 'Roles' AS table_name, COUNT(*) AS total FROM roles
UNION ALL
SELECT 'Users', COUNT(*) FROM users
UNION ALL
SELECT 'Customers', COUNT(*) FROM customers
UNION ALL
SELECT 'Delivery Zones', COUNT(*) FROM delivery_zones
UNION ALL
SELECT 'Courier Partners', COUNT(*) FROM courier_partners;