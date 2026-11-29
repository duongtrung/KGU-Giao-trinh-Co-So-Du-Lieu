-- Bảng 2.1, một đợt xét điểm. Mô hình dùng đúng cặp (MaSV, MaMH).
BEGIN;
CREATE TEMP TABLE mon_hoc_thu (
    ma_mh text PRIMARY KEY,
    ten_mh text NOT NULL
);
CREATE TEMP TABLE dang_ky_dot_thu (
    ma_sv text NOT NULL,
    ma_mh text REFERENCES mon_hoc_thu(ma_mh),
    diem numeric(3,1) CHECK (diem BETWEEN 0 AND 10),
    PRIMARY KEY (ma_sv, ma_mh)
);
INSERT INTO mon_hoc_thu VALUES ('CSDL','Cơ sở dữ liệu'), ('CTDL','Cấu trúc dữ liệu');
INSERT INTO dang_ky_dot_thu VALUES ('SV01','CSDL',8), ('SV01','CTDL',7), ('SV02','CSDL',9);

-- Khôi phục ba dòng của bảng trong giáo trình, kể cả tên môn.
SELECT d.ma_sv, d.ma_mh, m.ten_mh, d.diem
FROM dang_ky_dot_thu AS d
JOIN mon_hoc_thu AS m USING (ma_mh)
ORDER BY d.ma_sv, d.ma_mh;

-- Hai phản ví dụ cho thấy từng thuộc tính đơn lẻ không xác định điểm.
SELECT ma_sv, count(DISTINCT diem) AS so_diem_khac_nhau
FROM dang_ky_dot_thu GROUP BY ma_sv HAVING count(DISTINCT diem) > 1;
SELECT ma_mh, count(DISTINCT diem) AS so_diem_khac_nhau
FROM dang_ky_dot_thu GROUP BY ma_mh HAVING count(DISTINCT diem) > 1;

-- Một phép chèn trùng cặp bị bỏ qua, trả về 0 dòng mà không dừng buổi học.
INSERT INTO dang_ky_dot_thu VALUES ('SV01','CSDL',9)
ON CONFLICT (ma_sv, ma_mh) DO NOTHING
RETURNING ma_sv, ma_mh, diem;
ROLLBACK;
