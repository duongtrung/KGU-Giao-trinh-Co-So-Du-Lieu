-- Bài thực hành 3 • Nhiệm vụ 1–10. Từ hồ sơ sinh viên đến điều kiện “mọi điểm”.
BEGIN;
SET LOCAL search_path TO diem_hoc_phan, public;

-- 1. Có 5 mã nhưng chỉ 4 họ tên khác nhau.
SELECT masv, hoten, gioitinh FROM sinhvien ORDER BY masv;
SELECT count(*) AS ho_so, count(DISTINCT hoten) AS ten_khac_nhau FROM sinhvien;

-- 2. Ghép sinh viên → lớp → ngành → khoa qua các mã.
SELECT s.masv, s.hoten, s.ngaysinh, l.tenlop, l.nienkhoa
FROM sinhvien AS s JOIN lop AS l USING (malop)
JOIN nganh AS n USING (manganh) JOIN khoa AS k USING (makhoa)
WHERE s.gioitinh = 'Nữ' AND k.makhoa = 'TTTT' ORDER BY s.masv;

-- 3. Hai tập theo tên lớp và mã lớp phải có hiệu rỗng ở cả hai chiều.
WITH theo_ten AS (
    SELECT masv FROM sinhvien JOIN lop USING (malop)
    WHERE tenlop = 'Công nghệ thông tin khóa 11'
), theo_ma AS (
    SELECT masv FROM sinhvien WHERE malop = 'B22TT4'
)
SELECT 'chỉ theo tên' AS nguon, masv FROM (TABLE theo_ten EXCEPT TABLE theo_ma) AS a
UNION ALL
SELECT 'chỉ theo mã', masv FROM (TABLE theo_ma EXCEPT TABLE theo_ten) AS b
ORDER BY nguon, masv;

-- 4. Mã tỉnh CT cho biết địa chỉ của sinh viên 202448003 thuộc Cần Thơ.
SELECT s.masv, s.hoten, t.matinh, t.tentinh
FROM sinhvien AS s JOIN xa USING (maxa) JOIN tinh AS t USING (matinh)
WHERE s.gioitinh = 'Nam' AND t.matinh <> 'AG' ORDER BY s.masv;

-- 5. Giữ cả điểm chưa nhập của khoa TTTT.
SELECT s.masv, d.mahp, d.hocky, d.namhoc, d.diem,
       CASE WHEN d.diem IS NULL THEN 'Chưa công bố' ELSE 'Đã nhập' END AS trang_thai
FROM sinhvien AS s JOIN lop USING (malop) JOIN nganh USING (manganh)
JOIN dangky AS d USING (masv)
WHERE makhoa = 'TTTT' ORDER BY s.masv, d.namhoc, d.hocky, d.mahp;

-- 6. Mã sinh viên cố định cho hai dòng, hai tích là 32 và 25,5.
SELECT d.masv, d.mahp, h.sotc, d.diem, d.diem * h.sotc AS diem_nhan_tin_chi,
       sum(d.diem * h.sotc) OVER () AS tong_tich
FROM dangky AS d JOIN hocphan AS h USING (mahp)
WHERE d.masv = '202548001' AND d.hocky = 1 AND d.namhoc = '2025-2026'
ORDER BY d.mahp;

-- 7. Khung nhìn tạm sống trong phiên và được hoàn tác ở cuối tệp.
CREATE TEMP VIEW ho_so_khoa AS
SELECT s.masv, s.hoten, l.malop, l.tenlop, n.makhoa
FROM sinhvien AS s JOIN lop AS l USING (malop) JOIN nganh AS n USING (manganh);
SELECT (SELECT count(*) FROM ho_so_khoa) AS so_ho_so,
       (SELECT count(*) FROM sinhvien) AS so_sv;
SELECT * FROM ho_so_khoa WHERE makhoa = 'TTTT' ORDER BY masv;

-- 8. Hai lượt đăng ký, một điểm có giá trị, trung bình 8,5.
SELECT count(*) AS dang_ky, count(diem) AS co_diem, avg(diem) AS diem_tb
FROM dangky WHERE mahp = 'G26181' AND hocky = 1 AND namhoc = '2025-2026';

-- 9. EXISTS trả mỗi mã sinh viên một lần dù có nhiều điểm đạt.
SELECT s.masv FROM sinhvien AS s
WHERE s.malop = 'B22TT4' AND EXISTS (
    SELECT 1 FROM dangky AS d WHERE d.masv = s.masv AND d.hocky = 1
      AND d.namhoc = '2025-2026' AND d.diem >= 8
) ORDER BY s.masv;

-- 10. Có điểm và không có lượt nào vi phạm: điểm NULL cũng vi phạm yêu cầu.
WITH k AS (SELECT * FROM dangky WHERE hocky = 1 AND namhoc = '2025-2026')
SELECT s.masv FROM sinhvien AS s
WHERE s.malop = 'B22TT4'
  AND EXISTS (SELECT 1 FROM k WHERE k.masv = s.masv AND k.diem IS NOT NULL)
  AND NOT EXISTS (SELECT 1 FROM k WHERE k.masv = s.masv AND (k.diem IS NULL OR k.diem < 8))
ORDER BY s.masv;
ROLLBACK;
