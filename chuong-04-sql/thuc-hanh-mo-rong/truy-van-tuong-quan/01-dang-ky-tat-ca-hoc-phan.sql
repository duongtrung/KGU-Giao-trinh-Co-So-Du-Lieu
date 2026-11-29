-- Thực hành mở rộng. Điều kiện với mọi
SET search_path TO diem_hoc_phan, public;

-- So khớp cả mã học phần, mã sinh viên, học kỳ và năm học.
SELECT s.masv FROM sinhvien AS s
WHERE NOT EXISTS (
  SELECT 1 FROM (VALUES ('G26180'),('G26181')) AS y(mahp)
  WHERE NOT EXISTS (SELECT 1 FROM dangky AS d
    WHERE d.masv=s.masv AND d.mahp=y.mahp
      AND d.hocky=1 AND d.namhoc='2025-2026')
) ORDER BY s.masv;
