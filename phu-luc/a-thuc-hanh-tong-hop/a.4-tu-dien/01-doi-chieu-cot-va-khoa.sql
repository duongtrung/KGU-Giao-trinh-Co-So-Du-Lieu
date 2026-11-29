-- Phụ lục A.4 • So sánh kết quả với Bảng A.3 và Hình A.2.
-- Nạp trước du-lieu/01-quan-ly-diem.sql. Thứ tự cột trong khóa ghép là có nghĩa.
SELECT table_name AS bang, ordinal_position AS thu_tu, column_name AS cot,
       data_type AS kieu, is_nullable AS cho_phep_null
FROM information_schema.columns
WHERE table_schema = 'qldiem'
ORDER BY table_name, ordinal_position;

SELECT c.conrelid::regclass AS bang, c.conname AS rang_buoc,
       pg_get_constraintdef(c.oid) AS dinh_nghia
FROM pg_constraint AS c
JOIN pg_namespace AS n ON n.oid = c.connamespace
WHERE n.nspname = 'qldiem'
  AND c.contype IN ('p', 'f', 'u', 'c')
ORDER BY c.conrelid::regclass::text, c.conname;
