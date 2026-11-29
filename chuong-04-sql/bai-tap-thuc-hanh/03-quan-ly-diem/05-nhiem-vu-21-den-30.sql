-- Bài thực hành 3 • Nhiệm vụ 21–30. Xếp hạng, xét ngưỡng và cảnh báo.
BEGIN;
SET LOCAL search_path TO diem_hoc_phan, public;

-- 21. Đồng hạng 1 ở mức 8,0. Cùng điểm được cùng hạng vì mã sinh viên
-- chỉ xuất hiện trong ORDER BY cuối cùng, không đưa vào hàm xếp hạng.
SELECT masv, diem, dense_rank() OVER (ORDER BY diem DESC) AS hang
FROM dangky WHERE mahp = 'G26180' AND hocky = 1 AND namhoc = '2025-2026'
  AND diem IS NOT NULL ORDER BY hang, masv;

-- Thống kê học kỳ 1. Sau nối ngoài, một sinh viên chưa đăng ký có so_luot = 0.
CREATE TEMP VIEW bao_cao_hoc_ky AS
WITH ky AS (
    SELECT d.masv, d.mahp, d.diem, h.sotc
    FROM dangky AS d JOIN hocphan AS h USING (mahp)
    WHERE d.hocky = 1 AND d.namhoc = '2025-2026'
)
SELECT s.masv, count(k.mahp) AS so_luot, count(k.diem) AS so_diem,
       coalesce(sum(k.sotc), 0) AS tc_dang_ky,
       sum(k.diem * k.sotc) / nullif(sum(k.sotc) FILTER (WHERE k.diem IS NOT NULL),0) AS tb10
FROM sinhvien AS s LEFT JOIN ky AS k USING (masv) GROUP BY s.masv;

-- 22. Quy đổi thang 4 theo quy ước của bài; lọc trước khi làm tròn.
SELECT masv, round(tb10, 3) AS tb10, round(tb10 / 2.5, 3) AS tb4
FROM bao_cao_hoc_ky WHERE tb10 / 2.5 >= 2.5 ORDER BY masv;

-- 23. Dưới 10 tín chỉ, gồm cả người chưa đăng ký.
SELECT masv, tc_dang_ky FROM bao_cao_hoc_ky WHERE tc_dang_ky < 10 ORDER BY masv;

-- 24. Tách sinh viên điểm thấp khỏi sinh viên có lượt học nhưng chưa có điểm.
SELECT masv, tb10 FROM bao_cao_hoc_ky WHERE tb10 < 5 ORDER BY masv;
SELECT masv FROM bao_cao_hoc_ky WHERE so_luot > 0 AND so_diem = 0 ORDER BY masv;

-- 25. Sáu học phần của sinh viên 202548002 trong học kỳ 2.
SELECT masv, count(DISTINCT mahp) AS so_mon FROM dangky
WHERE hocky = 2 AND namhoc = '2025-2026' GROUP BY masv
HAVING count(DISTINCT mahp) > 5 ORDER BY masv;

-- 26. Dùng MAX trên kết quả CTE để trả tất cả người cùng điểm cao nhất.
WITH diem_nam AS (
    SELECT d.masv, sum(d.diem * h.sotc) / sum(h.sotc) AS tb
    FROM dangky AS d JOIN hocphan AS h USING (mahp)
    WHERE d.namhoc = '2024-2025' AND d.diem IS NOT NULL GROUP BY d.masv
)
SELECT masv, tb FROM diem_nam WHERE tb = (SELECT max(tb) FROM diem_nam) ORDER BY masv;

-- 27. Khóa học phần xuất hiện trong đăng ký vẫn được tính kể cả khi điểm NULL.
CREATE TEMP VIEW mon_trong_a AS
SELECT h.mahp FROM hocphan AS h
WHERE NOT EXISTS (SELECT 1 FROM dangky AS d WHERE d.mahp = h.mahp);
CREATE TEMP VIEW mon_trong_b AS
SELECT h.mahp FROM hocphan AS h LEFT JOIN dangky AS d USING (mahp) WHERE d.masv IS NULL;
TABLE mon_trong_a;
TABLE mon_trong_b;
(TABLE mon_trong_a EXCEPT TABLE mon_trong_b)
UNION ALL
(TABLE mon_trong_b EXCEPT TABLE mon_trong_a);

-- 28–29. Tính điểm cả năm một lần. Nối từ khoa để giữ các khoa có số đếm bằng 0.
CREATE TEMP VIEW khen_theo_khoa AS
WITH diem_nam AS (
    SELECT d.masv, sum(d.diem * h.sotc) / sum(h.sotc) / 2.5 AS tb4
    FROM dangky AS d JOIN hocphan AS h USING (mahp)
    WHERE d.namhoc = '2024-2025' AND d.diem IS NOT NULL GROUP BY d.masv
)
SELECT k.makhoa, count(d.masv) FILTER (WHERE d.tb4 >= 3.6) AS so_dat
FROM khoa AS k LEFT JOIN nganh USING (makhoa) LEFT JOIN lop USING (manganh)
LEFT JOIN sinhvien USING (malop) LEFT JOIN diem_nam AS d USING (masv)
GROUP BY k.makhoa;
SELECT * FROM khen_theo_khoa WHERE makhoa = 'TTTT';
SELECT * FROM khen_theo_khoa ORDER BY makhoa;

-- 30. Tình trạng chờ điểm không tự động xếp vào diện cảnh báo. Dòng minh chứng
-- thứ hai chỉ liệt kê những sinh viên đã đăng ký mà chưa có điểm nào được nhập.
SELECT masv, CASE WHEN so_luot = 0 THEN 'Chưa đăng ký'
                  ELSE 'Trung bình dưới 2,0 trên thang 4' END AS ly_do
FROM bao_cao_hoc_ky WHERE so_luot = 0 OR tb10 / 2.5 < 2.0 ORDER BY masv;
SELECT masv, 'Đang chờ điểm' AS trang_thai
FROM bao_cao_hoc_ky WHERE so_luot > 0 AND so_diem = 0 ORDER BY masv;
ROLLBACK;
