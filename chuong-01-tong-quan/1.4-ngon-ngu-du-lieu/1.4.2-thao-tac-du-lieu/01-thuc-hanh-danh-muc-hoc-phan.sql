-- Thực hành bổ sung. Tạo bảng thử, thêm dữ liệu rồi đọc kết quả
BEGIN;
CREATE TEMP TABLE hp_thu (
    ma_hp text PRIMARY KEY CHECK (ma_hp ~ '^[A-Z]{2}[0-9]{3}$'),
    ten_hp text NOT NULL,
    so_tc integer NOT NULL CHECK (so_tc > 0)
);
INSERT INTO hp_thu (ma_hp, ten_hp, so_tc)
VALUES ('TH101', 'Cơ sở dữ liệu', 3);
SELECT ma_hp, ten_hp FROM hp_thu WHERE so_tc = 3;
ROLLBACK;
