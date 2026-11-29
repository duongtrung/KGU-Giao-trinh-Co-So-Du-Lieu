-- Phụ lục C.1 • Luyện thêm trước khi giải các bài C.1–C.7.
-- Dữ liệu dùng chung trong du-lieu/. Mỗi mục dưới đây là một ví dụ độc lập.

-- Thực hành bổ sung. Kiểm tra kết nối và số dòng sau khi nạp dữ liệu
SELECT current_database() AS csdl,
       current_setting('server_encoding') AS bo_ma;
SELECT (SELECT count(*) FROM qldiem.sinh_vien) AS sinh_vien,
       (SELECT count(*) FROM qldiem.lop_hp) AS lop_hoc_phan,
       (SELECT count(*) FROM qldiem.dang_ky) AS dang_ky;

-- Thực hành bổ sung. Tạo bảng phúc khảo, bổ sung điều kiện rồi thu hồi bảng thử
BEGIN;
CREATE TABLE qldiem.phuc_khao_thu (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    so_tiep_nhan text NOT NULL UNIQUE,
    ma_sv text NOT NULL,
    ma_lhp text NOT NULL,
    ly_do text NOT NULL,
    FOREIGN KEY (ma_sv, ma_lhp)
        REFERENCES qldiem.dang_ky (ma_sv, ma_lhp)
);
ALTER TABLE qldiem.phuc_khao_thu
    ADD CONSTRAINT ly_do_co_noi_dung
    CHECK (char_length(trim(ly_do)) > 0);
INSERT INTO qldiem.phuc_khao_thu
    (so_tiep_nhan, ma_sv, ma_lhp, ly_do)
VALUES ('PK01','SV01','N01','Đề nghị kiểm tra tổng điểm');
SELECT so_tiep_nhan FROM qldiem.phuc_khao_thu;
DROP TABLE qldiem.phuc_khao_thu;
COMMIT;

-- Thực hành bổ sung. Theo dõi một lượt đăng ký qua các mốc của giao dịch
BEGIN;
INSERT INTO qldiem.dang_ky (ma_sv, ma_lhp, diem)
VALUES ('SV04','N02',NULL) RETURNING *;
SAVEPOINT sau_dang_ky;
UPDATE qldiem.dang_ky SET diem = 7.5
WHERE ma_sv = 'SV04' AND ma_lhp = 'N02' RETURNING *;
ROLLBACK TO SAVEPOINT sau_dang_ky;
DELETE FROM qldiem.dang_ky
WHERE ma_sv = 'SV04' AND ma_lhp = 'N02' RETURNING *;
ROLLBACK;

-- Thực hành bổ sung. Đổi mã khóa chính và kiểm tra khóa ngoại đã cập nhật
BEGIN;
UPDATE qldiem.sinh_vien SET ma_sv = 'SV01X'
WHERE ma_sv = 'SV01';
SELECT count(*) AS so_dang_ky
FROM qldiem.dang_ky WHERE ma_sv = 'SV01X';
ROLLBACK;
