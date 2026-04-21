CREATE DATABASE Hotel_Management;
USE Hotel_Management;

CREATE TABLE Hotel_Bookings (
    id INT PRIMARY KEY,
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO Hotel_Bookings (id, user_id, status) VALUES
-- User 1: ĐỦ điều kiện (>=10 đơn, >5 CANCELLED)
(1, 1, 'COMPLETED'),
(2, 1, 'CANCELLED'),
(3, 1, 'CANCELLED'),
(4, 1, 'CANCELLED'),
(5, 1, 'CANCELLED'),
(6, 1, 'CANCELLED'),
(7, 1, 'CANCELLED'),
(8, 1, 'PENDING'),
(9, 1, 'COMPLETED'),
(10, 1, 'COMPLETED'),

-- User 2: đủ tổng đơn nhưng CANCELLED <= 5
(11, 2, 'COMPLETED'),
(12, 2, 'CANCELLED'),
(13, 2, 'CANCELLED'),
(14, 2, 'CANCELLED'),
(15, 2, 'CANCELLED'),
(16, 2, 'CANCELLED'), -- = 5 cancelled
(17, 2, 'PENDING'),
(18, 2, 'COMPLETED'),
(19, 2, 'COMPLETED'),
(20, 2, 'COMPLETED'),

-- User 3: CANCELLED nhiều nhưng tổng < 10
(21, 3, 'CANCELLED'),
(22, 3, 'CANCELLED'),
(23, 3, 'CANCELLED'),
(24, 3, 'CANCELLED'),
(25, 3, 'CANCELLED'),
(26, 3, 'CANCELLED'),
(27, 3, 'COMPLETED'),

-- User 4: tổng đủ nhưng không có CANCELLED
(28, 4, 'COMPLETED'),
(29, 4, 'COMPLETED'),
(30, 4, 'COMPLETED'),
(31, 4, 'COMPLETED'),
(32, 4, 'COMPLETED'),
(33, 4, 'COMPLETED'),
(34, 4, 'COMPLETED'),
(35, 4, 'COMPLETED'),
(36, 4, 'COMPLETED'),
(37, 4, 'COMPLETED'),

-- User 5: edge case (10 đơn, đúng 6 CANCELLED => hợp lệ)
(38, 5, 'CANCELLED'),
(39, 5, 'CANCELLED'),
(40, 5, 'CANCELLED'),
(41, 5, 'CANCELLED'),
(42, 5, 'CANCELLED'),
(43, 5, 'CANCELLED'),
(44, 5, 'COMPLETED'),
(45, 5, 'COMPLETED'),
(46, 5, 'PENDING'),
(47, 5, 'COMPLETED');


SELECT user_id
FROM Hotel_Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 
AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END ) > 5; 

