-- Bài thực hành nhân sự. Số liệu minh họa, không phải bảng lương theo quy định.
BEGIN;
CREATE SCHEMA nhansu;
CREATE TABLE nhansu.phong (
    ma_ph text PRIMARY KEY,
    ten_ph text NOT NULL
);
CREATE TABLE nhansu.chuc_vu (
    ma_cv text PRIMARY KEY,
    ten_cv text NOT NULL
);
CREATE TABLE nhansu.cbgv (
    ma_nv text PRIMARY KEY,
    ho_ten text NOT NULL,
    chuc_vu text NOT NULL REFERENCES nhansu.chuc_vu(ma_cv),
    ma_ph text NOT NULL REFERENCES nhansu.phong(ma_ph),
    gioi_tinh text CHECK (gioi_tinh IN ('F','M')),
    he_so numeric(4,2) NOT NULL CHECK (he_so > 0)
);
INSERT INTO nhansu.phong VALUES
 ('09','Đào tạo'), ('10','Công nghệ thông tin'),
 ('11','Hệ thống thông tin'), ('12','Hợp tác');
INSERT INTO nhansu.chuc_vu VALUES
 ('GV','Giảng viên'), ('TK','Trưởng khoa'),
 ('TLGD','Trợ lý giảng dạy'), ('TSGD','Tập sự giảng dạy');
INSERT INTO nhansu.cbgv (ma_nv, ho_ten, chuc_vu, ma_ph, gioi_tinh, he_so) VALUES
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
COMMIT;
