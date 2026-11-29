-- Chỉ dành cho cơ sở dữ liệu mô phỏng của Bài C.7 sau nhánh A dùng COMMIT.
-- Chỉ điểm 7,5 đúng cặp SV02/N01 được đặt lại thành NULL.
UPDATE qldiem.dang_ky
SET diem = NULL
WHERE ma_sv = 'SV02' AND ma_lhp = 'N01' AND diem = 7.5
RETURNING ma_sv, ma_lhp, diem;
