-- 4.2.9. Biểu thức bảng chung
SET search_path TO sach4, public;

-- Ví dụ 4.21 · CTE đặt tên cho tập cán bộ nam.
WITH cbgv_nam AS
  (SELECT manv, hoten FROM cbgv WHERE gioitinh = 'M')
SELECT * FROM cbgv_nam ORDER BY manv;
