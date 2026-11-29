-- Phụ lục C.2 • Bài C.2
SELECT s.ma_sv FROM qldiem.sinh_vien AS s
WHERE NOT EXISTS (
  SELECT 1 FROM qldiem.dang_ky AS d
  WHERE d.ma_sv = s.ma_sv AND d.diem IS NOT NULL
) ORDER BY s.ma_sv;
