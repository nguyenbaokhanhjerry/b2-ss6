-- Phân tích lỗi
-- GROUP BY hotel_id -> mỗi khách sạn chỉ còn 1 dòng
-- room_name không nằm trong GROUP BY và không dùng hàm MIN/MAX
-- SQL không biết chọn room nào nên lỗi ONLY_FULL_GROUP_BY

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms (room_id, hotel_id, room_name, price_per_night) VALUES
(1, 1, 'Deluxe', 1000000),
(2, 1, 'Standard', 800000),
(3, 1, 'Suite', 1500000),
(4, 2, 'Standard', 600000),
(5, 2, 'Deluxe', 900000);

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;
