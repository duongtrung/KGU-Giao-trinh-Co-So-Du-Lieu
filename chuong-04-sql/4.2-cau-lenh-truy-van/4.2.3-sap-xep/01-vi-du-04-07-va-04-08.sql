-- 4.2.3. Sắp xếp theo nhiều cột
SET search_path TO sach4, public;

-- Ví dụ 4.7 · sắp theo loại, tên, mã.
SELECT madv, tendv, maloai FROM donvi
ORDER BY maloai, tendv COLLATE "C", madv;

-- Ví dụ 4.8 · hệ số lương giảm dần trong ngạch 01010.
SELECT * FROM ngachblg
WHERE mang = '01010' ORDER BY hesolg DESC, bac;
