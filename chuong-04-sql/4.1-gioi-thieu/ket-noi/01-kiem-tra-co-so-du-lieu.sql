-- 4.1. Kiểm tra cơ sở dữ liệu và lược đồ đang dùng

-- Chọn đúng lược đồ trước khi thực hiện ví dụ.
SET search_path TO sach4, public;
SELECT current_database(), current_schema();
