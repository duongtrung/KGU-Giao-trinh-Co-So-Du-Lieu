-- So sánh với hiệu ở mục 3.5.2. Đăng ký vẫn được tính khi điểm là NULL.
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N01'
INTERSECT
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N02'
ORDER BY ma_sv;
