-- Bài thực hành hóa đơn. Tiền tính bằng đồng. Giá bán chốt tại mỗi dòng.
BEGIN;
CREATE SCHEMA banhang;
CREATE TABLE banhang.hang (
    ma_hang text PRIMARY KEY,
    ten_hang text NOT NULL,
    gia_hien_tai numeric(12,0) NOT NULL CHECK (gia_hien_tai >= 0)
);
CREATE TABLE banhang.hoa_don (
    so_hd text PRIMARY KEY,
    ngay_lap date NOT NULL
);
CREATE TABLE banhang.dong_hd (
    so_hd text REFERENCES banhang.hoa_don(so_hd),
    ma_hang text REFERENCES banhang.hang(ma_hang),
    so_luong integer NOT NULL CHECK (so_luong > 0),
    don_gia_ban numeric(12,0) NOT NULL CHECK (don_gia_ban >= 0),
    PRIMARY KEY (so_hd, ma_hang)
);
INSERT INTO banhang.hang VALUES
 ('H01','Giấy A4',55000), ('H02','Bút mực',12000), ('H03','Bìa hồ sơ',8000);
INSERT INTO banhang.hoa_don VALUES
 ('HD01',DATE '2025-12-30'), ('HD02',DATE '2026-01-03');
INSERT INTO banhang.dong_hd VALUES
 ('HD01','H01',2,50000), ('HD01','H02',5,10000), ('HD02','H01',3,55000);
COMMIT;
