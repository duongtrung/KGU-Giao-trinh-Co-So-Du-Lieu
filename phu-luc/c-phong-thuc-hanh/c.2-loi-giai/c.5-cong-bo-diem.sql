-- Phụ lục C.2 • Bài C.5
SELECT l.ma_lhp, count(d.ma_sv) AS dang_ky,
       count(d.diem) AS co_diem,
       count(d.ma_sv) - count(d.diem) AS cho_diem
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
GROUP BY l.ma_lhp ORDER BY l.ma_lhp;
BEGIN;
UPDATE qldiem.dang_ky SET diem = 7.5
WHERE ma_sv = 'SV02' AND ma_lhp = 'N01'
  AND diem IS NULL RETURNING *;
UPDATE qldiem.dang_ky SET diem = 7.5
WHERE ma_sv = 'SV02' AND ma_lhp = 'N01'
  AND diem IS NULL RETURNING *;
ROLLBACK;
