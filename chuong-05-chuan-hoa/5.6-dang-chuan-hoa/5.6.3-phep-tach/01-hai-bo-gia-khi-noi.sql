-- Phản ví dụ ngay sau tiêu chuẩn tách nhị phân ở mục 5.6.3.
WITH r(a,b,c) AS (
    VALUES (1,'x','p'), (2,'x','q')
), ab AS (
    SELECT DISTINCT a,b FROM r
), bc AS (
    SELECT DISTINCT b,c FROM r
), khoi_phuc AS (
    SELECT ab.a, ab.b, bc.c FROM ab JOIN bc USING (b)
)
SELECT * FROM khoi_phuc
EXCEPT
SELECT * FROM r
ORDER BY a,c;
