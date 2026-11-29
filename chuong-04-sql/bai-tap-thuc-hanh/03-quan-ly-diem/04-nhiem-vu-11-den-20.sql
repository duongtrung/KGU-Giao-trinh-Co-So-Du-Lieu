-- Bài thực hành 3 • Nhiệm vụ 11–20. Từ điểm từng lượt đến báo cáo theo lớp.
BEGIN;
SET LOCAL search_path TO diem_hoc_phan, public;

-- 11. s.* trả đúng các thuộc tính của SINHVIEN, kể cả sau nhiều phép nối.
SELECT s.* FROM sinhvien AS s
JOIN xa USING (maxa) JOIN tinh AS t USING (matinh) JOIN lop USING (malop)
JOIN nganh USING (manganh)
WHERE s.gioitinh = 'Nam' AND t.matinh <> 'AG' AND makhoa = 'TTTT' ORDER BY s.masv;

-- 12. Giữ toàn bộ đồng hạng thay vì chọn một dòng có LIMIT 1.
WITH k AS (
    SELECT masv, diem FROM dangky
    WHERE mahp = 'G26180' AND hocky = 1 AND namhoc = '2025-2026'
)
SELECT masv, diem FROM k WHERE diem = (SELECT max(diem) FROM k) ORDER BY masv;

-- 13. Thêm khoa rỗng để kiểm chứng kết quả 0, sau đó quay lại điểm lưu.
SAVEPOINT truoc_khoa_moi;
INSERT INTO khoa VALUES ('LAB0','Khoa thử nghiệm',0);
SELECT k.makhoa, count(s.masv) AS so_sv
FROM khoa AS k LEFT JOIN nganh USING (makhoa) LEFT JOIN lop USING (manganh)
LEFT JOIN sinhvien AS s USING (malop)
WHERE k.makhoa IN ('KTCN', 'LAB0') GROUP BY k.makhoa ORDER BY k.makhoa;
ROLLBACK TO SAVEPOINT truoc_khoa_moi;

-- Chỉ các lượt có điểm được tính vào cả tử và mẫu ở câu 14.
CREATE TEMP VIEW diem_ky AS
SELECT d.*, h.sotc FROM dangky AS d JOIN hocphan AS h USING (mahp)
WHERE d.hocky = 1 AND d.namhoc = '2025-2026' AND d.diem IS NOT NULL;

-- 14. Nhóm đúng mã (≈ 8,214). Dòng thứ hai minh họa sai lệch khi gộp theo tên.
SELECT masv, round(sum(diem * sotc) / sum(sotc), 3) AS tb_dung
FROM diem_ky WHERE masv = '202548001' GROUP BY masv;
SELECT hoten, round(sum(diem * sotc) / sum(sotc), 3) AS tb_gop_nham_hai_nguoi
FROM diem_ky JOIN sinhvien USING (masv) WHERE hoten = 'Nguyễn Trường Tộ' GROUP BY hoten;

-- 15. Trong một kỳ, khóa chính khiến mỗi sinh viên chỉ có một lượt mỗi học phần.
SELECT count(*) AS so_luot, count(DISTINCT mahp) AS so_hoc_phan,
       round(sum(diem * sotc) / nullif(sum(sotc) FILTER (WHERE diem IS NOT NULL), 0), 3) AS tb
FROM dangky JOIN hocphan USING (mahp)
WHERE masv = '202548002' AND hocky = 2 AND namhoc = '2025-2026';

-- 16. Xem tất cả các lần học rồi chỉ giữ kỳ gần nhất của mỗi học phần.
SELECT mahp, namhoc, hocky, diem FROM dangky WHERE masv = '202448003'
ORDER BY mahp, namhoc, hocky;
SELECT DISTINCT ON (mahp) mahp, namhoc, hocky, diem
FROM dangky WHERE masv = '202448003' ORDER BY mahp, namhoc DESC, hocky DESC;

-- 17. Nối ngoài giữ khoa chưa có sinh viên hoặc lớp.
SELECT k.makhoa, count(DISTINCT l.malop) AS so_lop, count(DISTINCT s.masv) AS so_sv
FROM khoa AS k LEFT JOIN nganh USING (makhoa) LEFT JOIN lop AS l USING (manganh)
LEFT JOIN sinhvien AS s USING (malop) GROUP BY k.makhoa ORDER BY k.makhoa;

-- 18. Khi không có lượt học, COUNT(d.mahp) cho 0.
SELECT s.masv, count(d.mahp) AS so_luot, count(DISTINCT d.mahp) AS so_hoc_phan
FROM sinhvien AS s LEFT JOIN dangky AS d USING (masv) GROUP BY s.masv ORDER BY s.masv;

-- 19. Thu mỗi lượt vào nhóm (người, môn) rồi cộng tín chỉ môn đúng một lần.
WITH tung_mon AS (
    SELECT d.masv, h.mahp, h.sotc, count(*) AS so_luot
    FROM dangky AS d JOIN hocphan AS h USING (mahp)
    GROUP BY d.masv, h.mahp, h.sotc
)
SELECT s.masv, coalesce(sum(t.sotc * t.so_luot), 0) AS tin_chi_theo_luot,
       count(t.mahp) AS so_mon, coalesce(sum(t.sotc), 0) AS tin_chi_theo_mon
FROM sinhvien AS s JOIN lop AS l USING (malop) LEFT JOIN tung_mon AS t USING (masv)
WHERE l.manganh = 'CNTT' AND l.nienkhoa = '2024-2029'
GROUP BY s.masv ORDER BY s.masv;

-- 20. B25N2 có 0 sinh viên, mặc dù LEFT JOIN tạo 1 dòng giữ chỗ.
SELECT l.malop, count(*) AS dong_sau_noi, count(s.masv) AS so_sv
FROM lop AS l LEFT JOIN sinhvien AS s USING (malop)
WHERE l.manganh = 'NNA' AND l.nienkhoa = '2025-2029'
GROUP BY l.malop ORDER BY l.malop;
ROLLBACK;
