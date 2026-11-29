-- 4.2.7. Truy vấn con
SET search_path TO sach4, public;

-- Ví dụ 4.15 · tìm theo phòng của cán bộ mã 230.
SELECT * FROM cbgv
WHERE maph = (SELECT maph FROM cbgv WHERE manv = '230')
ORDER BY manv;

-- Ví dụ 4.16 · giữ mọi cán bộ cùng đạt hệ số thấp nhất.
SELECT * FROM cbgv
WHERE hesolg = (SELECT min(hesolg) FROM cbgv) ORDER BY manv;
