-- Chương 1, Ví dụ 1.9 và 1.10 trong giáo trình chỉnh lý.
-- Nạp tệp trọn vẹn trong một phiên. Bảng thật của người học được tách khỏi ví dụ.
-- ROLLBACK cuối tệp hoàn tác cả hai thao tác tạo bảng và thêm dữ liệu.
BEGIN;
CREATE TEMP TABLE kgu_khoi_tao_phien (id integer);
SET LOCAL search_path TO pg_temp;
CREATE TABLE HOCPHAN (
    Mahp VARCHAR(5) PRIMARY KEY CHECK (Mahp ~ '^[A-Z]{2}[0-9]{3}$'),
    Tenhp VARCHAR(100) NOT NULL,
    Sotc INTEGER NOT NULL CHECK (Sotc > 0)
);
INSERT INTO HOCPHAN (Mahp, Tenhp, Sotc) VALUES ('TH101', 'Cơ sở dữ liệu', 3);
SELECT Mahp, Tenhp FROM HOCPHAN WHERE Sotc = 3;
ROLLBACK;
