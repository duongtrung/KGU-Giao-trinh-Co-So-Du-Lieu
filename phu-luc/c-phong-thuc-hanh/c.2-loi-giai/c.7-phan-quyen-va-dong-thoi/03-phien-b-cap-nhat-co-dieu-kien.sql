-- Chạy tại B sau khi A đã khóa dòng qua 02-phien-a-cong-bo-diem.sql.
BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE qldiem.dang_ky SET diem = 8.0
WHERE ma_sv = 'SV02' AND ma_lhp = 'N01' AND diem IS NULL RETURNING *;
-- A xác nhận thì B trả 0 dòng; A hủy thì B sẽ thấy lại NULL và có thể sửa 1 dòng.
ROLLBACK;
SELECT diem FROM qldiem.dang_ky WHERE ma_sv = 'SV02' AND ma_lhp = 'N01';
