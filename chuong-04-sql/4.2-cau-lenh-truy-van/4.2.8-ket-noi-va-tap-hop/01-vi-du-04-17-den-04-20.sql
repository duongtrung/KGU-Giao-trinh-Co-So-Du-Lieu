-- 4.2.8. Kết nối ngoài và phép tập hợp
SET search_path TO sach4, public;

-- Ghép hệ số lương vào các khoảng nửa mở.
SELECT c.manv, c.hesolg, n.nhom FROM cbgv c
JOIN (VALUES (0,3,'A'),(3,4,'B'),(4,10,'C')) AS n(duoi,tren,nhom)
ON c.hesolg >= n.duoi AND c.hesolg < n.tren ORDER BY c.manv;

-- Ví dụ 4.17 · giữ cả loại đơn vị chưa có đơn vị trực thuộc.
SELECT d.madv, d.tendv, d.maloai AS loai_cua_dv,
       l.maloai AS ma_loai, l.tenloai FROM donvi AS d
RIGHT JOIN loaidv AS l ON d.maloai = l.maloai
ORDER BY l.maloai, d.madv;

-- Ví dụ 4.18 · hợp hai tập đơn vị.
SELECT tendv, maloai FROM donvi WHERE maloai = 2
UNION
SELECT tendv, maloai FROM donvi WHERE maloai = 3
ORDER BY maloai, tendv;

-- Ví dụ 4.19 · tập thứ nhất, danh sách cán bộ nam.
SELECT manv, hoten FROM cbgv WHERE gioitinh = 'M' ORDER BY manv;

-- Tập thứ hai, danh sách trợ lý giảng dạy.
SELECT manv, hoten FROM cbgv WHERE chucvu = 'TLGD' ORDER BY manv;

-- Giao hai tập ở trên, so sánh cả mã lẫn họ tên.
SELECT manv, hoten FROM cbgv WHERE gioitinh = 'M'
INTERSECT
SELECT manv, hoten FROM cbgv WHERE chucvu = 'TLGD'
ORDER BY manv;

-- Ví dụ 4.20 · hiệu hai tập.
SELECT manv, hoten FROM cbgv WHERE gioitinh = 'M'
EXCEPT
SELECT manv, hoten FROM cbgv WHERE chucvu = 'TLGD'
ORDER BY manv;
