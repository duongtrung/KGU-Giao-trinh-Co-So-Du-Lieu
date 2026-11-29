-- Thực hành bổ sung. Ai đăng ký N01 nhưng không đăng ký N02
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N01'
EXCEPT
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N02'
ORDER BY ma_sv;

-- Ca đối chiếu 6 trên bộ dữ liệu bổ sung
SELECT ma_sv FROM qldiem.sinh_vien
EXCEPT
SELECT ma_sv FROM qldiem.dang_ky
ORDER BY ma_sv;
