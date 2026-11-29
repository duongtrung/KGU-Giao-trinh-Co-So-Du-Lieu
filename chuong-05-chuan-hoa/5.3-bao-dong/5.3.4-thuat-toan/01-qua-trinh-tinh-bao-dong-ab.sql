-- Mục 5.3.4.2. Bài kiểm tra sau Ví dụ 5.8.
-- Mỗi lượt xét các vế trái trên tập đã biết ở ĐẦU lượt.
WITH RECURSIVE
quy_tac(ve_trai,ve_phai) AS (
    VALUES (ARRAY['D'], ARRAY['E']),
           (ARRAY['C'], ARRAY['D']),
           (ARRAY['A','B'], ARRAY['C'])
),
tien_trinh(luot, tap_thuoc_tinh, da_dung) AS (
    SELECT 0, ARRAY['A','B'], false
    UNION ALL
    SELECT t.luot + 1, moi.tap, moi.tap = t.tap_thuoc_tinh
    FROM tien_trinh AS t
    CROSS JOIN LATERAL (
        SELECT ARRAY(
            SELECT unnest(t.tap_thuoc_tinh)
            UNION
            SELECT unnest(q.ve_phai)
            FROM quy_tac AS q
            WHERE q.ve_trai <@ t.tap_thuoc_tinh
            ORDER BY 1
        ) AS tap
    ) AS moi
    WHERE NOT t.da_dung
)
SELECT luot, array_to_string(tap_thuoc_tinh,'') AS bao_dong_tam, da_dung
FROM tien_trinh
ORDER BY luot;
