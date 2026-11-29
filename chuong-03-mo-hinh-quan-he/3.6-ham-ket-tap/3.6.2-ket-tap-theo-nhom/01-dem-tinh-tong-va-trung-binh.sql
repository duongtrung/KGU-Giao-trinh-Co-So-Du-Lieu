-- Thực hành bổ sung. Đếm lượt mua và đếm mặt hàng khác nhau
WITH ct(ma_kh, ma_hh, so_luong) AS (
  VALUES ('L0001','009',30),  ('L0001','009',20),
         ('L0001','005',100), ('L0002','010',80),
         ('L0003','007',50),  ('S0004','003',400),
         ('S0004','001',190), ('S0004','003',250),
         ('S0005','001',450), ('S0005','002',200),
         ('S0005','008',110), ('S0005','006',200),
         ('S0005','004',150)
)
SELECT ma_kh, count(*) AS so_dong, count(DISTINCT ma_hh) AS so_ma,
       sum(so_luong) AS tong_luong
FROM ct GROUP BY ma_kh ORDER BY ma_kh;

-- Thực hành bổ sung. Tính số lượt đăng ký và số điểm đã nhập
SELECT l.ma_lhp, count(d.ma_sv) AS luot_dang_ky,
       count(d.diem) AS so_diem, round(avg(d.diem), 2) AS diem_tb
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
GROUP BY l.ma_lhp
ORDER BY l.ma_lhp;

-- Ca đối chiếu 5 trên bộ dữ liệu bổ sung
SELECT count(*) AS so_lop, count(d.diem) AS so_diem,
       avg(d.diem) AS diem_tb
FROM qldiem.dang_ky AS d
JOIN qldiem.lop_hp AS l ON l.ma_lhp = d.ma_lhp
WHERE d.ma_sv = 'SV02' AND l.hoc_ky = '2025-1';

-- Ca đối chiếu 10 trên bộ dữ liệu bổ sung
WITH da_qua AS (
  SELECT DISTINCT d.ma_sv, l.ma_hp
  FROM qldiem.dang_ky AS d
  JOIN qldiem.lop_hp AS l ON l.ma_lhp = d.ma_lhp
  WHERE d.diem >= 5
)
SELECT s.ma_sv, count(q.ma_hp) AS so_hoc_phan
FROM qldiem.sinh_vien AS s
LEFT JOIN da_qua AS q ON q.ma_sv = s.ma_sv
GROUP BY s.ma_sv
ORDER BY s.ma_sv;
