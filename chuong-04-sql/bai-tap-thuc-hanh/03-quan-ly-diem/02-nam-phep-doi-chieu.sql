-- Thực hành 3. Điểm chưa công bố: 2 đăng ký G26181, một điểm, trung bình 8.5.
SET search_path TO diem_hoc_phan, public;
SELECT count(*) AS so_dang_ky,count(diem) AS da_cham,avg(diem) AS tb
FROM dangky WHERE mahp='G26181' AND hocky=1 AND namhoc='2025-2026';
-- Hai người cùng tên có điểm và học phần khác nhau. Trung bình SV 202548001 ≈ 8.214.
SELECT d.masv,round(sum(d.diem*h.sotc)/sum(h.sotc),3) AS tb10
FROM dangky d JOIN hocphan h ON h.mahp=d.mahp
WHERE d.masv='202548001' AND d.hocky=1 AND d.namhoc='2025-2026' AND d.diem IS NOT NULL
GROUP BY d.masv;
-- B25N2: 0 sinh viên; B25NN: 1.
SELECT l.malop,count(s.masv) AS so_sv FROM lop l
LEFT JOIN sinhvien s ON s.malop=l.malop WHERE l.manganh='NNA'
GROUP BY l.malop ORDER BY l.malop;
-- Khác với lượt đăng ký, điểm đủ cả hai học phần chỉ có SV 202548001.
SELECT s.masv FROM sinhvien s WHERE NOT EXISTS (
 SELECT 1 FROM (VALUES ('G26180'),('G26181')) AS y(mahp)
 WHERE NOT EXISTS (SELECT 1 FROM dangky d WHERE d.masv=s.masv
 AND d.mahp=y.mahp AND d.hocky=1 AND d.namhoc='2025-2026' AND d.diem IS NOT NULL))
ORDER BY s.masv;
-- Các khoa có 0/1 người đạt theo quy ước mô phỏng, năm 2024–2025.
WITH tb AS (
 SELECT d.masv,sum(d.diem*h.sotc)/sum(h.sotc)/2.5 AS tb4
 FROM dangky d JOIN hocphan h ON h.mahp=d.mahp
 WHERE d.namhoc='2024-2025' AND d.diem IS NOT NULL GROUP BY d.masv
)
SELECT k.makhoa,count(tb.masv) FILTER(WHERE tb.tb4>=3.6) AS so_dat
FROM khoa k LEFT JOIN nganh n USING (makhoa) LEFT JOIN lop l USING (manganh)
LEFT JOIN sinhvien s USING (malop) LEFT JOIN tb USING (masv)
GROUP BY k.makhoa ORDER BY k.makhoa;
