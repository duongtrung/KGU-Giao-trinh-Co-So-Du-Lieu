-- Mục 6.1.1, TH6.2. Đổi độ đo trên cùng truy vấn [3,4]. Nạp năm học liệu trước.
SELECT ma_doan, nhung <=> '[3,4]'::vector AS d_cos
FROM hoclieu.doan WHERE pham_vi = 'cong_khai' AND hieu_luc
ORDER BY nhung <=> '[3,4]'::vector, ma_doan LIMIT 3;
SELECT ma_doan, nhung <-> '[3,4]'::vector AS d_l2
FROM hoclieu.doan WHERE pham_vi = 'cong_khai' AND hieu_luc
ORDER BY nhung <-> '[3,4]'::vector, ma_doan LIMIT 3;
SELECT ma_doan, -(nhung <#> '[3,4]'::vector) AS ip
FROM hoclieu.doan WHERE ma_doan IN ('A','E')
ORDER BY ip DESC, ma_doan;
