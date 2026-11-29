-- Mục 6.1.1 và Bài TH6.2. Tạo năm đoạn A–E để so sánh các độ đo.
-- Chạy ở CSDL thực hành. Quản trị viên có thể kích hoạt vector trước cho cả lớp.
-- Có thể nạp lại một bộ dữ liệu đúng; giao dịch hoàn tác nếu gặp dữ liệu khác mẫu.
BEGIN;
CREATE EXTENSION IF NOT EXISTS vector;
CREATE SCHEMA IF NOT EXISTS hoclieu;
CREATE TABLE IF NOT EXISTS hoclieu.doan (
    ma_doan text PRIMARY KEY,
    tieu_de text NOT NULL,
    pham_vi text NOT NULL CHECK (pham_vi IN ('cong_khai','noi_bo')),
    hieu_luc boolean NOT NULL,
    nhung vector(2) NOT NULL CHECK (vector_norm(nhung) > 0)
);
CREATE TEMP TABLE mau_th6 (LIKE hoclieu.doan) ON COMMIT DROP;
INSERT INTO mau_th6 (ma_doan, tieu_de, pham_vi, hieu_luc, nhung) VALUES
('A','Bảo lưu kết quả','cong_khai',true,'[3,4]'),
 ('B','Quy trình tạm nghỉ','cong_khai',true,'[4,3]'),
 ('C','Đăng ký học phần','cong_khai',true,'[0,5]'),
 ('D','Quy định cũ','cong_khai',false,'[-3,4]'),
 ('E','Ghi chú nội bộ','noi_bo',true,'[6,8]');
INSERT INTO hoclieu.doan (ma_doan, tieu_de, pham_vi, hieu_luc, nhung)
SELECT ma_doan, tieu_de, pham_vi, hieu_luc, nhung FROM mau_th6
ON CONFLICT (ma_doan) DO NOTHING;
DO $doi_chieu$
BEGIN
    IF EXISTS (
        SELECT ma_doan, tieu_de, pham_vi, hieu_luc, nhung FROM hoclieu.doan
        EXCEPT
        SELECT ma_doan, tieu_de, pham_vi, hieu_luc, nhung FROM mau_th6
    ) THEN
        RAISE EXCEPTION 'Lược đồ hoclieu hiện có dữ liệu khác bộ mẫu A–E. Hãy dùng một CSDL thực hành mới.';
    END IF;
END
$doi_chieu$;
COMMIT;
