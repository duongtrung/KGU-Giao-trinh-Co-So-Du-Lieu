-- Mục 2.5. Một phòng được nhận diện bởi cả nhà và số phòng.
BEGIN;
CREATE TEMP TABLE nha_thu (ma_nha text PRIMARY KEY, ten_nha text NOT NULL);
CREATE TEMP TABLE phong_thu (
    ma_nha text REFERENCES nha_thu(ma_nha) ON DELETE RESTRICT,
    so_phong integer CHECK (so_phong > 0),
    suc_chua integer NOT NULL CHECK (suc_chua > 0),
    PRIMARY KEY (ma_nha, so_phong)
);
INSERT INTO nha_thu VALUES ('A','Nhà A'), ('B','Nhà B');
INSERT INTO phong_thu VALUES ('A',101,4), ('B',101,6);
SELECT n.ten_nha, p.so_phong, p.suc_chua
FROM nha_thu AS n JOIN phong_thu AS p USING (ma_nha)
WHERE p.so_phong = 101
ORDER BY p.ma_nha;

-- Nếu xóa nhà A khi còn phòng, khóa ngoại sẽ chặn thao tác.
-- Phạm vi EXCEPTION chỉ hoàn tác câu lệnh thử, cho phép quan sát kết quả.
DO $$
BEGIN
    DELETE FROM nha_thu WHERE ma_nha = 'A';
    RAISE EXCEPTION 'Chưa chặn được thao tác xóa nhà còn phòng.';
EXCEPTION WHEN foreign_key_violation THEN
    RAISE NOTICE 'Khóa ngoại đã giữ lại nhà A cùng phòng 101.';
END $$;
SELECT count(*) AS so_nha_con_lai FROM nha_thu;
ROLLBACK;
