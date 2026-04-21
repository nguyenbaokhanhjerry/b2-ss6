-- Phân tích lỗi
-- GROUP BY hotel_id -> mỗi khách sạn chỉ còn 1 dòng
-- room_name không nằm trong GROUP BY và không dùng hàm MIN/MAX
-- SQL không biết chọn room nào nên lỗi ONLY_FULL_GROUP_BY

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;