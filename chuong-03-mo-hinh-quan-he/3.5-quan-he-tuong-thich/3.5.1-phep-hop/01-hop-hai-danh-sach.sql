-- Phép hợp loại trùng. Đổi UNION thành UNION ALL để đối chiếu số dòng.
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N01'
UNION
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N02'
ORDER BY ma_sv;
