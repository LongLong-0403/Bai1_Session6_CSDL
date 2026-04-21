SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

/*
Thứ tự thực thi chuẩn của SQL là:
FROM
WHERE
GROUP BY
HAVING
SELECT
ORDER BY

vấn đề nằm ở where chạy trước group by -> trong khi hàm sum chỉ được tính sau khi group by 
Tại thời điểm WHERE chạy, chưa có SUM(), nên database engine không hiểu và báo lỗi cú pháp.

cách sửa 
Điều kiện liên quan đến aggregate phải dùng HAVING, không phải WHERE.

*/
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;
