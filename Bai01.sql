-- vì Ở phần Where không để 
-- được Các hàm tổ hợp nên  hệ thống sẽ báo lỗi 
-- và sẽ không thể thực thi được

-- CODE 

CREATE DATABASE `Bai01`;

SET SQL_SAFE_UPDATES = 0;
USE `Bai01`;

CREATE TABLE `Booking` (
	`Booking_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `City` VARCHAR(150) NOT NULL,
    `Total_Price` FLOAT,
	`Status` VARCHAR(100)  NOT NULL
);

INSERT INTO `Booking` (`City`, `Total_Price`, `Status`)
VALUES
('Hà Nội', 120.50, 'Confirmed'),
('Hồ Chí Minh', 250.00, 'Pending'),
('Đà Nẵng', 180.75, 'Canceled'),
('Hải Phòng', 95.20, 'Confirmed'),
('Nha Trang', 300.00, 'Confirmed'),
('Huế', 150.00, 'Pending'),
('Cần Thơ', 110.40, 'Canceled'),
('Đà Lạt', 220.90, 'Confirmed'),
('Quảng Ninh', 275.60, 'Pending'),
('Phú Quốc', 400.00, 'Confirmed');

UPDATE `Booking`
SET `Status` = 'Completed'
WHERE `Status` = 'Confirmed';

UPDATE `Booking`
SET `Status` = 'Uncomplete'
WHERE `Status` IN ('Pending', 'Canceled');

SELECT `City`, SUM(`Total_Price`) AS `Revenue`
FROM `booking`
WHERE `Status` = 'Completed'
GROUP BY `City`
HAVING SUM(`Total_Price`) > 0;