-- Thực hành mở rộng. Toàn bộ vòng đời một đơn phúc khảo

-- Bắt đầu một giao dịch cho toàn bộ bài.
SET search_path TO diem_hoc_phan, public;
BEGIN;
CREATE TABLE phuc_khao (
  masv text REFERENCES sinhvien(masv),
  mahp text REFERENCES hocphan(mahp),
  hocky smallint NOT NULL, namhoc text NOT NULL,
  diem_de_nghi numeric(3,1) CHECK (diem_de_nghi BETWEEN 0 AND 10),
  PRIMARY KEY (masv, mahp, hocky, namhoc),
  FOREIGN KEY (masv, mahp, hocky, namhoc)
    REFERENCES dangky(masv, mahp, hocky, namhoc)
);

-- Điểm đề nghị 8,5; cập nhật lên 9 rồi quay về điểm lưu.
INSERT INTO phuc_khao VALUES
  ('202548001','G26180',1,'2025-2026',8.5);
SAVEPOINT da_them;
UPDATE phuc_khao SET diem_de_nghi = 9
WHERE masv='202548001' AND mahp='G26180'
  AND hocky=1 AND namhoc='2025-2026'
RETURNING masv, diem_de_nghi;
ROLLBACK TO SAVEPOINT da_them;

-- Tạo khung nhìn báo cáo và chỉ mục.
CREATE VIEW v_phuc_khao AS
SELECT mahp, hocky, namhoc, count(*) AS so_don
FROM phuc_khao GROUP BY mahp, hocky, namhoc;
CREATE INDEX phuc_khao_hoc_phan
ON phuc_khao(mahp, hocky, namhoc);
SELECT * FROM v_phuc_khao;

-- Xóa trong giao dịch, xem dòng trả về rồi hủy mọi thay đổi.
DELETE FROM phuc_khao WHERE masv='202548001'
  AND mahp='G26180' AND hocky=1 AND namhoc='2025-2026'
RETURNING masv, diem_de_nghi;
ROLLBACK;
