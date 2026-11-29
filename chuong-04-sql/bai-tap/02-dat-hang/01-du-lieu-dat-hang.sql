-- Bài 2. Khách hàng, đơn đặt, giao hàng và hóa đơn.
BEGIN;
CREATE SCHEMA dat_hang;
SET LOCAL search_path TO dat_hang, public;
CREATE TABLE khach_hang(ma_kh text PRIMARY KEY,ten_kh text NOT NULL,dia_chi text NOT NULL,dthoai text);
CREATE TABLE don_dh(stt_dh integer PRIMARY KEY,ngay_dh date NOT NULL,ma_kh text NOT NULL REFERENCES khach_hang);
CREATE TABLE hoa_don(stt_hd integer PRIMARY KEY,ngay_hd date NOT NULL,stt_dh integer NOT NULL REFERENCES don_dh);
CREATE TABLE hang(ma_hg text PRIMARY KEY,ten_hg text NOT NULL,dvt text NOT NULL);
CREATE TABLE yeu_cau(stt_dh integer REFERENCES don_dh,ma_hg text REFERENCES hang,
    so_lg_can integer NOT NULL CHECK(so_lg_can>0),PRIMARY KEY(stt_dh,ma_hg));
CREATE TABLE ban(stt_hd integer REFERENCES hoa_don,ma_hg text REFERENCES hang, so_lg_ban integer NOT NULL CHECK(so_lg_ban>0),
    gia_ban numeric(14,0) NOT NULL CHECK(gia_ban>=0),PRIMARY KEY(stt_hd,ma_hg));
INSERT INTO khach_hang VALUES ('K1','Đại lý A','Cần Thơ',NULL),('K2','Đại lý B','An Giang',NULL),('K3','Đại lý C','Huế',NULL);
INSERT INTO hang VALUES ('G1','Gạo dài xuất khẩu loại I','kg'),('G2','Gạo thơm','kg'),('G3','Nếp','kg');
INSERT INTO don_dh VALUES (50,DATE '2025-11-01','K1'),(100,DATE '2025-12-12','K2'),(101,DATE '2026-01-01','K3');
INSERT INTO yeu_cau VALUES (50,'G1',800),(50,'G2',200),(100,'G1',3000),(101,'G3',100);
INSERT INTO hoa_don VALUES (99,DATE '2025-11-04',50),(100,DATE '2025-12-13',100),(101,DATE '2026-01-02',101);
INSERT INTO ban VALUES (99,'G1',800,19000),(99,'G2',200,18000),(100,'G1',3000,20000),(101,'G3',100,21000);
COMMIT;
