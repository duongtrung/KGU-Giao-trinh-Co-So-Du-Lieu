-- Mục 6.2.2, TH6.2. Nạp bộ học liệu A–E trước.
-- Hai đoạn đứng đầu còn hiệu lực và công khai. E nội bộ nên bị loại dù nó cùng hướng với A.
SELECT ma_doan, tieu_de,
       round((nhung <=> '[3,4]'::vector)::numeric, 3) AS d_cos
FROM hoclieu.doan
WHERE pham_vi = 'cong_khai' AND hieu_luc
ORDER BY nhung <=> '[3,4]'::vector, ma_doan
LIMIT 2;

-- Đối chiếu ba toán tử trên đoạn B: khoảng cách Euclid, tích vô hướng và độ tương đồng cosin.
SELECT ma_doan, nhung <-> '[3,4]'::vector AS euclid,
       -(nhung <#> '[3,4]'::vector) AS tich_vo_huong,
       1 - (nhung <=> '[3,4]'::vector) AS tuong_dong
FROM hoclieu.doan WHERE ma_doan = 'B';
