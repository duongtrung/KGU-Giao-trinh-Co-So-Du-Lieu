-- Tình huống cán bộ viên chức mô phỏng; ngạch, bậc và hệ số chỉ để luyện truy vấn.
BEGIN;
CREATE SCHEMA cbvc;
CREATE TABLE cbvc.loai_dv (
    ma_loai integer PRIMARY KEY,
    ten_loai text NOT NULL
);
CREATE TABLE cbvc.don_vi (
    ma_dv text PRIMARY KEY, ten_dv text NOT NULL,
    ma_loai integer NOT NULL REFERENCES cbvc.loai_dv(ma_loai)
);
CREATE TABLE cbvc.ngach (
    ma_ng text PRIMARY KEY,
    ten_ng text NOT NULL
);
CREATE TABLE cbvc.bac_ngach (
    ma_ng text REFERENCES cbvc.ngach(ma_ng),
    bac smallint CHECK (bac > 0),
    he_so numeric(4,2) NOT NULL CHECK (he_so > 0),
    PRIMARY KEY (ma_ng,bac)
);
CREATE TABLE cbvc.can_bo (
    ma_nv text PRIMARY KEY, ho_ten text NOT NULL, ngay_sinh date NOT NULL,
    ma_dv text NOT NULL REFERENCES cbvc.don_vi(ma_dv),
    ma_ng text NOT NULL, bac smallint NOT NULL, ngay_xep date NOT NULL,
    FOREIGN KEY (ma_ng,bac) REFERENCES cbvc.bac_ngach(ma_ng,bac)
);
INSERT INTO cbvc.loai_dv VALUES
 (2,'hành chính'),(3,'sự nghiệp'),(5,'hạch toán độc lập'),(6,'loại dự phòng');
INSERT INTO cbvc.don_vi VALUES
 ('001','Trung tâm đào tạo',3),('002','Phòng quản lý hành chính',2),
 ('003','Văn phòng thanh niên',2),('070','Ban quản lý vốn sinh viên',5),
 ('071','Đơn vị quản lý thị trường',5);
INSERT INTO cbvc.ngach VALUES
 ('01003','Chuyên viên'),('01004','Cán sự'),('01005','Kỹ thuật viên đánh máy'),
 ('01008','Nhân viên văn thư'),('01010','Lái xe cơ quan');
INSERT INTO cbvc.bac_ngach VALUES
 ('01003',5,3.66),('01003',7,4.32),('01003',8,4.65),
 ('01004',5,3.34),('01004',6,3.65),('01004',7,3.96),
 ('01004',8,4.27),('01004',9,4.58),('01004',10,4.89),('01004',11,5.20),
 ('01005',4,2.46),('01005',5,2.66),('01005',6,2.86),
 ('01008',10,2.97),('01008',11,3.15),
 ('01010',8,3.26),('01010',11,3.86),('01010',12,4.06);
INSERT INTO cbvc.can_bo (ma_nv,ho_ten,ngay_sinh,ma_dv,ma_ng,bac,ngay_xep) VALUES
 ('1028','Trần Quang Hùng',DATE '1985-01-21','002','01003',5,DATE '2010-12-01'),
 ('1040','Nguyễn Ngọc Hà',DATE '1981-12-22','002','01003',7,DATE '2010-12-01'),
 ('1042','Trần Ánh Tuyết',DATE '1984-03-13','002','01004',8,DATE '2011-01-01'),
 ('1043','Lưu Kim Dung',DATE '1987-05-18','002','01004',7,DATE '2011-01-01'),
 ('1065','Phan Kim Thành',DATE '1979-12-22','002','01004',10,DATE '2011-01-01'),
 ('1156','Trần Nhật Quang',DATE '1987-06-15','003','01005',4,DATE '2011-09-01'),
 ('1134','Nguyễn Hào Phong',DATE '1987-07-15','003','01010',8,DATE '2013-12-01'),
 ('1159','Phan Thành Khởi',DATE '1989-08-25','003','01008',11,DATE '2014-03-01'),
 ('1160','Ong Kim Khôi',DATE '1988-12-21','003','01010',8,DATE '2015-02-01'),
 ('1218','Lý Thành Liêm',DATE '1980-09-15','070','01010',11,DATE '2015-10-01'),
 ('1219','Đào Vân Sơn',DATE '1981-03-26','070','01003',7,DATE '2016-12-01'),
 ('1220','Danh Kim Thư',DATE '1982-07-14','070','01004',11,DATE '2016-12-01');
COMMIT;
