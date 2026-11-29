-- Thực hành bổ sung. Đăng ký đủ từng lớp bắt buộc
WITH bat_buoc(ma_lhp) AS (VALUES ('N01'), ('N02'))
SELECT s.ma_sv
FROM qldiem.sinh_vien AS s
WHERE NOT EXISTS (
  SELECT 1 FROM bat_buoc AS b
  WHERE NOT EXISTS (
    SELECT 1 FROM qldiem.dang_ky AS d
    WHERE d.ma_sv = s.ma_sv AND d.ma_lhp = b.ma_lhp
  )
)
ORDER BY s.ma_sv;
