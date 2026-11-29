-- 4.2.6. Ghép nhiều bảng
SET search_path TO sach4, public;

-- Ghép theo cả mã ngạch và bậc để tránh nhân bản dòng.
SELECT c.manv, b.hesolg FROM cbvc AS c
JOIN ngachblg AS b ON b.mang = c.mang AND b.bac = c.bac
WHERE c.mang = '01003' ORDER BY c.manv;

-- Ví dụ 4.13 · tên đầy đủ và điều kiện ghép trong WHERE.
SELECT ngach.mang, tenng, bac, hesolg FROM ngach, ngachblg
WHERE ngach.mang = ngachblg.mang ORDER BY ngach.mang, bac;

-- Cùng câu hỏi, có bí danh.
SELECT a.mang, a.tenng, b.bac, b.hesolg FROM ngach a, ngachblg b
WHERE a.mang = b.mang ORDER BY a.mang, b.bac;

-- Cùng câu hỏi, điều kiện ghép trong JOIN ON.
SELECT a.mang, a.tenng, b.bac, b.hesolg FROM ngach AS a
JOIN ngachblg AS b ON a.mang = b.mang ORDER BY a.mang, b.bac;

-- Ví dụ 4.14 · ghép đơn vị với loại đơn vị trong WHERE.
SELECT d.tendv, l.tenloai FROM donvi d, loaidv l
WHERE d.maloai = l.maloai ORDER BY d.madv;

-- So sánh kết quả khi dùng JOIN ON.
SELECT d.tendv, l.tenloai FROM donvi AS d
JOIN loaidv AS l ON d.maloai = l.maloai ORDER BY d.madv;
