-- Mục 5.5.3, áp dụng cho Ví dụ 5.23 ở 5.6.6.
-- Duyệt 64 tập con của 6 thuộc tính; phù hợp cho bài minh họa nhỏ này.
BEGIN;
CREATE TEMP TABLE quy_tac_5_23 (ve_trai text[], ve_phai text[]) ON COMMIT DROP;
INSERT INTO quy_tac_5_23 VALUES
 (ARRAY['A','B'],ARRAY['C']),     (ARRAY['D'],ARRAY['E','G']),
 (ARRAY['C'],ARRAY['A']),         (ARRAY['B','E'],ARRAY['C']),
 (ARRAY['B','C'],ARRAY['D']),     (ARRAY['C','G'],ARRAY['B','D']),
 (ARRAY['A','C','D'],ARRAY['B']), (ARRAY['C','E'],ARRAY['A','G']);

CREATE FUNCTION pg_temp.bao_dong_5_23(x text[]) RETURNS text[]
LANGUAGE plpgsql STABLE AS $$
DECLARE
    hien_tai text[] := x;
    tiep_theo text[];
BEGIN
    LOOP
        SELECT ARRAY(
            SELECT unnest(hien_tai)
            UNION
            SELECT unnest(f.ve_phai)
            FROM pg_temp.quy_tac_5_23 AS f
            WHERE f.ve_trai <@ hien_tai
            ORDER BY 1
        ) INTO tiep_theo;
        IF tiep_theo = hien_tai THEN
            RETURN tiep_theo;
        END IF;
        hien_tai := tiep_theo;
    END LOOP;
END
$$;

-- Bước 1: sinh mỗi tập con đúng một lần bằng cách chỉ thêm phần tử ở bên phải.
WITH RECURSIVE
thuoc_tinh(vi_tri,ten) AS (
    VALUES (1,'A'),(2,'B'),(3,'C'),(4,'D'),(5,'E'),(6,'G')
),
tap_con(x,vi_tri_cuoi) AS (
    SELECT ARRAY[]::text[],0
    UNION ALL
    SELECT array_append(t.x,a.ten),a.vi_tri
    FROM tap_con AS t JOIN thuoc_tinh AS a ON a.vi_tri > t.vi_tri_cuoi
),
-- Bước 2: giữ tập có bao đóng chứa toàn bộ sáu thuộc tính.
sieu_khoa AS MATERIALIZED (
    SELECT x FROM tap_con WHERE cardinality(pg_temp.bao_dong_5_23(x)) = 6
)
-- Bước 3: loại siêu khóa chứa một siêu khóa nhỏ hơn.
SELECT array_to_string(s.x,'') AS khoa_ung_vien
FROM sieu_khoa AS s
WHERE NOT EXISTS (
    SELECT 1 FROM sieu_khoa AS n
    WHERE n.x <@ s.x AND cardinality(n.x) < cardinality(s.x)
)
ORDER BY khoa_ung_vien;
ROLLBACK;
