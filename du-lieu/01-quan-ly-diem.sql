-- Chỉ chạy một lần trong CSDL thực hành trống, mã hóa UTF8.
-- Tạo lược đồ trong một giao dịch; nếu có đối tượng trùng tên, dừng và ROLLBACK.
BEGIN;
CREATE SCHEMA qldiem;
CREATE TABLE qldiem.lop (
    ma_lop text PRIMARY KEY,
    ten_lop text NOT NULL
);
CREATE TABLE qldiem.sinh_vien (
    ma_sv text PRIMARY KEY,
    ho_ten text NOT NULL,
    ngay_sinh date NOT NULL,
    ma_lop text NOT NULL REFERENCES qldiem.lop(ma_lop) ON UPDATE CASCADE
);
CREATE TABLE qldiem.hoc_phan (
    ma_hp text PRIMARY KEY CHECK (ma_hp ~ '^[A-Z]{2}[0-9]{3}$'),
    ten_hp text NOT NULL,
    so_tc smallint NOT NULL CHECK (so_tc BETWEEN 1 AND 10)
);
CREATE TABLE qldiem.lop_hp (
    ma_lhp text PRIMARY KEY,
    ma_hp text NOT NULL REFERENCES qldiem.hoc_phan(ma_hp) ON UPDATE CASCADE,
    hoc_ky text NOT NULL CHECK (hoc_ky ~ '^[0-9]{4}-[12]$')
);
CREATE TABLE qldiem.dang_ky (
    ma_sv text REFERENCES qldiem.sinh_vien(ma_sv) ON UPDATE CASCADE,
    ma_lhp text REFERENCES qldiem.lop_hp(ma_lhp) ON UPDATE CASCADE,
    diem numeric(3,1) CHECK (diem BETWEEN 0 AND 10),
    PRIMARY KEY (ma_sv, ma_lhp)
);
INSERT INTO qldiem.lop (ma_lop, ten_lop) VALUES
 ('L01', 'Công nghệ thông tin A'), ('L02', 'Công nghệ thông tin B'),
 ('L03', 'Hệ thống thông tin');
INSERT INTO qldiem.sinh_vien (ma_sv, ho_ten, ngay_sinh, ma_lop) VALUES
 ('SV01','Lê Minh An',DATE '2005-04-12','L01'),
 ('SV02','Trần Khánh Linh',DATE '2005-09-30','L01'),
 ('SV03','Lê Minh An',DATE '2004-02-21','L02'),
 ('SV04','Võ Gia Hân',DATE '2005-08-08','L02');
INSERT INTO qldiem.hoc_phan (ma_hp, ten_hp, so_tc) VALUES
 ('TH101','Cơ sở dữ liệu',3), ('TH102','Lập trình',4),
 ('TH103','Mạng máy tính',3);
INSERT INTO qldiem.lop_hp (ma_lhp, ma_hp, hoc_ky) VALUES
 ('N01','TH101','2025-1'), ('N02','TH102','2025-1'),
 ('N03','TH101','2025-2'), ('N04','TH103','2025-2');
INSERT INTO qldiem.dang_ky (ma_sv, ma_lhp, diem) VALUES
 ('SV01','N01',8), ('SV01','N02',7), ('SV02','N01',NULL),
 ('SV02','N02',9), ('SV03','N01',4), ('SV03','N03',6);
COMMIT;
