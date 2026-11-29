-- Chương 4. Bộ dữ liệu kiểm chứng cho hai bài tập tự luận.
BEGIN;
CREATE SCHEMA cong_trinh;
SET LOCAL search_path TO cong_trinh, public;
CREATE TABLE phongban(mapb text PRIMARY KEY,tenpb text NOT NULL);
CREATE TABLE nhanvien(manv text PRIMARY KEY,hoten text NOT NULL,ngaysinh date NOT NULL,gt text NOT NULL,
    diachi text NOT NULL,mapb text NOT NULL REFERENCES phongban,luong numeric NOT NULL CHECK(luong>=0));
CREATE TABLE congtrinh(mact text PRIMARY KEY,tenct text NOT NULL,diadiem text NOT NULL,
    ngaycapgp date NOT NULL, ngaykc date NOT NULL, ngayht date,
    CHECK(ngaykc>=ngaycapgp AND (ngayht IS NULL OR ngayht>=ngaykc)));
CREATE TABLE phancong(mact text REFERENCES congtrinh,manv text REFERENCES nhanvien,
    slngaycong integer NOT NULL CHECK(slngaycong>0),PRIMARY KEY(mact,manv));
INSERT INTO phongban VALUES ('TC','Tài chính'),('KT','Kỹ thuật'),('HC','Hành chính');
INSERT INTO nhanvien VALUES
 ('N1','Lê Diễm',DATE '1998-08-10','Nữ','Cần Thơ','TC',12000000),
 ('N2','Nguyễn Duy',DATE '1995-08-26','Nam','An Giang','KT',12000000),
 ('N3','Trần Hà',DATE '1996-09-09','Nữ','An Giang','TC',10500000);
INSERT INTO congtrinh VALUES ('X','Kho vật tư','Cần Thơ',DATE '2025-02-01',DATE '2025-03-01',NULL),
 ('Y','Nhà học','An Giang',DATE '2025-03-01',DATE '2025-04-01',NULL);
INSERT INTO phancong VALUES ('X','N1',25),('X','N2',23);
COMMIT;
