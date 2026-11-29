-- Chương 4. Hai bộ dữ liệu CBGV và CBVC theo danh pháp của ví dụ 4.1–4.21.
-- Dùng CSDL thực hành trống. Các hệ số, tên và mức tiền đều là dữ liệu mô phỏng.
BEGIN;
CREATE SCHEMA sach4;
SET LOCAL search_path TO sach4, public;
CREATE TABLE chucvu (macv text PRIMARY KEY, tencv text NOT NULL);
CREATE TABLE cbgv (manv text PRIMARY KEY, hoten text NOT NULL,
    chucvu text NOT NULL REFERENCES chucvu(macv), maph text NOT NULL,
    gioitinh text NOT NULL CHECK (gioitinh IN ('F','M')),
    hesolg numeric(4,2) NOT NULL CHECK (hesolg > 0));
CREATE TABLE loaidv (maloai integer PRIMARY KEY, tenloai text NOT NULL);
CREATE TABLE donvi (madv text PRIMARY KEY, tendv text NOT NULL,
    maloai integer NOT NULL REFERENCES loaidv(maloai));
CREATE TABLE ngach (mang text PRIMARY KEY, tenng text NOT NULL);
CREATE TABLE ngachblg (mang text REFERENCES ngach(mang),
    bac integer CHECK (bac > 0), hesolg numeric(4,2) NOT NULL CHECK (hesolg > 0),
    PRIMARY KEY (mang,bac));
CREATE TABLE cbvc (madv text NOT NULL REFERENCES donvi(madv), manv text PRIMARY KEY,
    holot text NOT NULL, ten text NOT NULL, gioi text NOT NULL, ngays date NOT NULL,
    mang text NOT NULL, bac integer NOT NULL, ngayxep date NOT NULL,
    FOREIGN KEY (mang,bac) REFERENCES ngachblg(mang,bac));
INSERT INTO chucvu VALUES
 ('GV','Giảng viên'), ('TK','Trưởng khoa'),
 ('TLGD','Trợ lý giảng dạy'), ('TSGD','Tập sự giảng dạy');
INSERT INTO cbgv (manv, hoten, chucvu, maph, gioitinh, hesolg) VALUES
 ('100','Phan Anh Thơ','GV','09','F',3.00),
 ('101','Thái Mỹ Thanh','GV','09','F',3.66),
 ('107','Huỳnh Trung Nghĩa','TK','10','M',4.32),
 ('108','Đỗ Hoàng Khải','TK','09','M',3.66),
 ('214','Thái Hà Lan','TLGD','10','F',2.34),
 ('216','Danh Minh Thủ','TLGD','10','M',2.34),
 ('217','Nguyễn Hùng Minh','TLGD','10','M',2.34),
 ('220','Quách Ái Văn','TLGD','10','F',2.34),
 ('228','Nguyễn Kiều Anh Thư','TLGD','11','F',2.34),
 ('230','Trần Thanh Liêm','TSGD','10','M',2.34);
INSERT INTO loaidv VALUES
    (2, 'Hành chánh'),
    (3, 'Sự nghiệp hoàn toàn'),
    (5, 'Hạch toán độc lập'),
    (6, 'Loại dự phòng');
INSERT INTO donvi VALUES
    ('001', 'Trường Trung học Kinh tế Kỹ thuật', 3),
    ('002', 'Phòng quản lý hành chánh', 2),
    ('003', 'Văn phòng đại diện thanh niên', 2),
    ('070', 'Ban quản lý vốn sinh viên', 5),
    ('071', 'Lực lượng quản lý thị trường', 5);
INSERT INTO ngach VALUES
    ('01002', 'Chuyên viên chính'),
    ('01003', 'Chuyên viên'),
    ('01004', 'Cán sự'),
    ('01005', 'Kỹ thuật viên đánh máy'),
    ('01008', 'Nhân viên văn thư'),
    ('01010', 'Lái xe cơ quan');
INSERT INTO ngachblg VALUES
    ('01002', 1, 4.44),
    ('01002', 2, 4.76),
    ('01002', 3, 5.08),
    ('01003', 5, 3.66),
    ('01003', 7, 4.32),
    ('01003', 8, 4.65),
    ('01004', 5, 3.34),
    ('01004', 6, 3.65),
    ('01004', 7, 3.96),
    ('01004', 8, 4.27),
    ('01004', 9, 4.58),
    ('01004', 10, 4.89),
    ('01005', 4, 2.46),
    ('01005', 5, 2.66),
    ('01005', 6, 2.86),
    ('01008', 10, 2.97),
    ('01008', 11, 3.15),
    ('01010', 8, 3.26),
    ('01010', 11, 3.86),
    ('01010', 12, 4.06),
    ('01004', 11, 5.2);
INSERT INTO cbvc VALUES
    ('002', '1028', 'Trần Quang', 'Hùng', 'Nam', '1985-01-21', '01003', 5, '2010-12-01'),
    ('002', '1040', 'Nguyễn Ngọc', 'Hà', 'Nữ', '1981-12-22', '01003', 7, '2010-12-01'),
    ('002', '1042', 'Trần Ánh', 'Tuyết', 'Nữ', '1984-03-13', '01004', 8, '2011-01-01'),
    ('002', '1043', 'Lưu Kim', 'Dung', 'Nữ', '1987-05-18', '01004', 7, '2011-01-01'),
    ('002', '1065', 'Phan Kim', 'Thành', 'Nam', '1979-12-22', '01004', 10, '2011-01-01'),
    ('003', '1156', 'Trần Nhật', 'Quang', 'Nam', '1987-06-15', '01005', 4, '2011-09-01'),
    ('003', '1134', 'Nguyễn Hào', 'Phong', 'Nam', '1987-07-15', '01010', 8, '2013-12-01'),
    ('003', '1159', 'Phan Thành', 'Khởi', 'Nam', '1989-08-25', '01008', 11, '2014-03-01'),
    ('003', '1160', 'Ong Kim', 'Khôi', 'Nam', '1988-12-21', '01010', 8, '2015-02-01'),
    ('070', '1218', 'Lý Thành', 'Liêm', 'Nam', '1980-09-15', '01010', 11, '2015-10-01'),
    ('070', '1219', 'Đào Vân', 'Sơn', 'Nam', '1981-03-26', '01003', 7, '2016-12-01'),
    ('070', '1220', 'Danh Kim', 'Thư', 'Nữ', '1982-07-14', '01004', 11, '2016-12-01');
COMMIT;
