-- Ví dụ 6.2. Chạy trong cùng kết nối, ngay sau Ví dụ 6.1.
-- So sánh: hai bản ghi thuộc chủ đề csdl, một bản ghi trả về khi tra khóa id = 2.
SELECT id, chu_de FROM hoc_lieu_vd
WHERE chu_de = 'csdl' ORDER BY id;

SELECT id, chu_de, nhung FROM hoc_lieu_vd WHERE id = 2;

SELECT id, nhung <=> '[1,0,0]' AS khoang_cach
FROM hoc_lieu_vd WHERE chu_de = 'csdl'
ORDER BY nhung <=> '[1,0,0]', id LIMIT 3;

SELECT '[0,0]'::vector <-> '[0,3]'::vector AS euclid,
       -('[3,4]'::vector <#> '[4,3]'::vector) AS tich_vo_huong;
ROLLBACK;
