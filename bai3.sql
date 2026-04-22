/*
NOT IN:
NOT IN phải duyệt toàn bộ tập hợp con trước khi so sánh.
Nếu có giá trị NULL trong subquery, toàn bộ kết quả có thể bị vô hiệu (logic 3 giá trị trong SQL).
Không có cơ chế dừng sớm (short-circuit).
	
NOT EXISTS:
Short-circuit evaluation: Khi hệ quản trị tìm thấy một bản ghi khớp, nó ngay lập tức dừng kiểm tra và trả về TRUE cho EXISTS.
Điều này cực kỳ quan trọng khi dữ liệu lớn (5 triệu users, hàng chục triệu payments).
Không bị ảnh hưởng bởi NULL.
Tối ưu hóa tốt hơn vì subquery là correlated (liên kết trực tiếp với từng dòng của bảng Students).

nên bạn B thắng 
*/

-- code 
SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);
