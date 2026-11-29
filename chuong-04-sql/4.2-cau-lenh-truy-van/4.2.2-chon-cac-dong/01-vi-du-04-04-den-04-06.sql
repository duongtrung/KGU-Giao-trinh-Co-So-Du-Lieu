-- 4.2.2. Lọc hàng
SET search_path TO sach4, public;

-- Ví dụ 4.4 · sáu cán bộ trong phòng 10.
SELECT * FROM cbgv WHERE maph = '10' ORDER BY manv;

-- Ví dụ 4.5 · phòng 09 hoặc 11.
SELECT * FROM cbgv
WHERE maph = '09' OR maph = '11' ORDER BY manv;

-- Cùng điều kiện viết bằng IN.
SELECT * FROM cbgv WHERE maph IN ('09','11') ORDER BY manv;

-- Ví dụ 4.6 · tên đơn vị bắt đầu bằng từ Phòng.
SELECT madv, tendv, maloai FROM donvi
WHERE tendv LIKE 'Phòng%' ORDER BY madv;
