-- Giải pháp 1: dùng OR
SELECT order_id, customer_id, status, reason
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';
   
-- Giải pháp 2: Dùng IN 

SELECT order_id, customer_id, status, reason
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- SO SÁNH
-- 1. CODE SẠCH
-- OR:
--   - Viết dài, lặp lại nhiều lần
--   - Khó đọc khi số lượng điều kiện tăng
-- IN:
--   - Ngắn gọn, gom nhóm rõ ràng
--   - Dễ nhìn, dễ hiểu hơn
-- => IN tốt hơn ✅

-- 2. KHẢ NĂNG MỞ RỘNG
-- OR:
--   - Nếu tăng lên 20 nguyên nhân → phải viết 20 dòng OR
--   - Dễ thiếu sót, khó maintain
-- IN:
--   - Chỉ cần thêm phần tử vào danh sách
--   - Dễ mở rộng, dễ bảo trì
-- => IN tốt hơn rõ rệt

-- 3. HIỆU NĂNG
-- OR:
--   - SQL Engine vẫn xử lý từng điều kiện
-- IN:
--   - Thường được optimizer chuyển thành logic tương đương OR
--   - Một số DB tối ưu tốt hơn với IN
-- => Thực tế: gần như tương đương

-- XỬ LÝ BẪY
-- Nếu không có nguyên nhân (mảng rỗng)
-- → KHÔNG chạy query này
-- → hoặc biết trước là sẽ không có kết quả
-- Sử dụng giải pháp IN

SELECT order_id, customer_id, status, reason
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');