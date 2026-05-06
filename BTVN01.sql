SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0
ORDER BY revenue DESC;

-- Giải thích
/*
Đoạn SQL trên dễ gây hiểu nhầm vì cách viết không phản ánh đúng thứ tự thực thi (Execution Order) của Database Engine. 
Trong thực tế, hệ quản trị sẽ xử lý theo thứ tự: FROM → WHERE → GROUP BY → HAVING → SELECT. 
Điều này có nghĩa là điều kiện trong HAVING chỉ được đánh giá sau khi dữ liệu đã được gom nhóm và tính toán hàm SUM. 
Nếu người viết không hiểu rõ thứ tự này, có thể nhầm lẫn rằng mọi điều kiện lọc đều giống WHERE. 
Cụ thể, HAVING SUM(total_price) > 0 phụ thuộc vào kết quả tổng hợp,trong khi giá trị này chưa tồn tại ở các bước trước đó. 
Vì vậy, nếu hệ thống hoặc dữ liệu không đảm bảo cho việc tính toán SUM (ví dụ kiểu dữ liệu không hợp lệ), 
Database Engine sẽ từ chối thực thi. Tóm lại, lỗi xuất phát từ việc chưa hiểu rõ rằng HAVING chỉ hoạt động sau bước GROUP BY và chỉ dùng cho dữ liệu đã được tổng hợp.
*/