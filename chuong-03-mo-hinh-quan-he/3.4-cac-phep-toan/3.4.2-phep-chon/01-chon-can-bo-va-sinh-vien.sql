-- Thực hành bổ sung. Chọn cán bộ rồi chiếu mã
SELECT ma_nv, ho_ten
FROM nhansu.cbgv
WHERE chuc_vu = 'TK' AND he_so >= 3.0
ORDER BY ma_nv;

-- Ca đối chiếu 3 trên bộ dữ liệu bổ sung
SELECT ma_nv FROM nhansu.cbgv
WHERE chuc_vu = 'TLGD' AND ma_ph = '10'
ORDER BY ma_nv;

-- Ca đối chiếu 6 trên bộ dữ liệu bổ sung
SELECT DISTINCT ma_sv FROM qldiem.dang_ky
WHERE diem >= 8
ORDER BY ma_sv;
