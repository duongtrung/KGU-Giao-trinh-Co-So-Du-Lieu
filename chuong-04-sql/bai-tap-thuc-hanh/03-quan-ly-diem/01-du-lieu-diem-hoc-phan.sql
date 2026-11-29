-- Lược đồ tám quan hệ trong bài thực hành 3, Chương 4.
BEGIN;
CREATE SCHEMA diem_hoc_phan;
SET LOCAL search_path TO diem_hoc_phan, public;
CREATE TABLE khoa (makhoa text PRIMARY KEY, tenkhoa text NOT NULL, socbgd integer CHECK (socbgd >= 0));
CREATE TABLE nganh (manganh text PRIMARY KEY, tennganh text NOT NULL, nambatdau integer NOT NULL,
    makhoa text NOT NULL REFERENCES khoa);
CREATE TABLE lop (malop text PRIMARY KEY, tenlop text NOT NULL, nienkhoa text NOT NULL,
    manganh text NOT NULL REFERENCES nganh);
CREATE TABLE tinh (matinh text PRIMARY KEY, tentinh text NOT NULL);
CREATE TABLE xa (maxa text PRIMARY KEY, tenxa text NOT NULL, matinh text NOT NULL REFERENCES tinh);
CREATE TABLE sinhvien (masv text PRIMARY KEY, hoten text NOT NULL, ngaysinh date NOT NULL,
    sodt text, gioitinh text NOT NULL CHECK (gioitinh IN ('Nam','Nữ')),
    maxa text NOT NULL REFERENCES xa, malop text NOT NULL REFERENCES lop);
CREATE TABLE hocphan (mahp text PRIMARY KEY, tenhp text NOT NULL, sotiet integer NOT NULL CHECK(sotiet>0),
    sotc integer NOT NULL CHECK(sotc>0));
CREATE TABLE dangky (masv text REFERENCES sinhvien, mahp text REFERENCES hocphan,
    hocky smallint CHECK(hocky IN (1,2)), namhoc text CHECK(namhoc ~ '^[0-9]{4}-[0-9]{4}$'),
    diem numeric(3,1) CHECK(diem BETWEEN 0 AND 10), PRIMARY KEY(masv,mahp,hocky,namhoc));
INSERT INTO khoa VALUES ('TTTT','Thông tin và Truyền thông',12),('KTCN','Kỹ thuật công nghệ',9),('NN','Ngoại ngữ',7);
INSERT INTO nganh VALUES ('CNTT','Công nghệ thông tin',2017,'TTTT'),('KT','Kỹ thuật',2020,'KTCN'),('NNA','Ngôn ngữ Anh',2018,'NN');
INSERT INTO lop VALUES ('B22TT4','Công nghệ thông tin khóa 11','2024-2029','CNTT'),
 ('B25KT','Kỹ thuật khóa 12','2025-2029','KT'),('B25NN','Ngôn ngữ Anh khóa 12','2025-2029','NNA'),
 ('B25N2','Ngôn ngữ Anh 2','2025-2029','NNA');
INSERT INTO tinh VALUES ('AG','An Giang'),('CT','Cần Thơ');
INSERT INTO xa VALUES ('X01','Địa bàn A','AG'),('X02','Địa bàn B','CT');
INSERT INTO sinhvien VALUES
 ('202548001','Nguyễn Trường Tộ',DATE '2006-01-08',NULL,'Nam','X01','B22TT4'),
 ('202548002','Phan Thanh Nhàn',DATE '2006-06-15',NULL,'Nữ','X02','B22TT4'),
 ('202448003','Lưu Minh Nhật',DATE '2005-10-12',NULL,'Nam','X02','B22TT4'),
 ('202548004','Nguyễn Trường Tộ',DATE '2006-12-04',NULL,'Nam','X02','B25KT'),
 ('202548005','Lê Ánh',DATE '2005-07-01',NULL,'Nữ','X01','B25NN');
INSERT INTO hocphan VALUES ('G26180','Cơ sở dữ liệu',55,4),('G26181','Lập trình',45,3),
 ('G26182','Mạng máy tính',45,3),('G26183','Thống kê',45,3),('G26184','Đại số',30,2),
 ('G26185','Giải tích',45,3),('G26186','Toán rời rạc',45,3),('G26187','Đồ họa',45,3);
INSERT INTO dangky VALUES
 ('202548001','G26180',1,'2025-2026',8.0),('202548001','G26181',1,'2025-2026',8.5),
 ('202548002','G26180',1,'2025-2026',8.0),('202548002','G26181',1,'2025-2026',NULL),
 ('202448003','G26180',1,'2024-2025',4),('202448003','G26180',1,'2025-2026',6),
 ('202548005','G26181',2,'2024-2025',9.5),('202548004','G26182',1,'2025-2026',4.0),
 ('202548002','G26181',2,'2025-2026',9),('202548002','G26182',2,'2025-2026',8),
 ('202548002','G26183',2,'2025-2026',8),('202548002','G26184',2,'2025-2026',7),
 ('202548002','G26185',2,'2025-2026',7),('202548002','G26186',2,'2025-2026',7);
COMMIT;
