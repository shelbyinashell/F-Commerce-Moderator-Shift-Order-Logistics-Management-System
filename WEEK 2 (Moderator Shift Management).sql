USE fcommerce_db;
-- Shift Logs Table
CREATE TABLE shift_logs (
    shift_id INT AUTO_INCREMENT PRIMARY KEY,
    moderator_id INT NOT NULL,
    check_in DATETIME NOT NULL,
    check_out DATETIME,
    total_hours DECIMAL(5,2),
    FOREIGN KEY (moderator_id) REFERENCES users(user_id)
);
-- View Shift Logs
SELECT * FROM shift_logs;

-- Moderator Check-in
INSERT INTO shift_logs (moderator_id, check_in)
VALUES (2, NOW());
-- View Check-in
SELECT * FROM shift_logs;

-- Moderator Check-out
UPDATE shift_logs
SET check_out = NOW(),
    total_hours = TIMESTAMPDIFF(MINUTE, check_in, NOW()) / 60
WHERE shift_id = 1;
-- View Shift
SELECT * FROM shift_logs;

-- Moderator Shift Report
SELECT
    u.full_name,
    s.shift_id,
    s.check_in,
    s.check_out,
    s.total_hours
FROM shift_logs s
JOIN users u ON s.moderator_id = u.user_id;

-- Total Working Hours
SELECT
    u.full_name,
    COUNT(s.shift_id) AS total_shifts,
    COALESCE(SUM(s.total_hours), 0) AS total_hours
FROM users u
LEFT JOIN shift_logs s ON u.user_id = s.moderator_id
WHERE u.role_id = 2
GROUP BY u.user_id, u.full_name;
-- Verify Shift Records
SELECT * FROM shift_logs;

-- Final Shift Summary
SELECT
    COUNT(*) AS total_shifts,
    COUNT(DISTINCT moderator_id) AS active_moderators,
    SUM(total_hours) AS total_working_hours
FROM shift_logs;