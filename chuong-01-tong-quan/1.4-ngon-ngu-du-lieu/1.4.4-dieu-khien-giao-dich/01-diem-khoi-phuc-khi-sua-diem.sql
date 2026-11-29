-- Cần lược đồ qldiem.
-- Thực hành bổ sung. Thử sửa điểm đến một mốc và quay lại
BEGIN;
SAVEPOINT truoc_khi_sua;
UPDATE qldiem.dang_ky SET diem = 8.5
WHERE ma_sv = 'SV01' AND ma_lhp = 'N01';
ROLLBACK TO SAVEPOINT truoc_khi_sua;
SELECT diem FROM qldiem.dang_ky
WHERE ma_sv = 'SV01' AND ma_lhp = 'N01';
COMMIT;
