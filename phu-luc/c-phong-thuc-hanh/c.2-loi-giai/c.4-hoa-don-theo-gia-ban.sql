-- Phụ lục C.2 • Bài C.4
SELECT so_hd, sum(so_luong * don_gia_ban) AS tong
FROM banhang.dong_hd GROUP BY so_hd ORDER BY so_hd;
SELECT h.ma_hang FROM banhang.hang AS h
WHERE NOT EXISTS (SELECT 1 FROM banhang.dong_hd AS d
                  WHERE d.ma_hang = h.ma_hang)
ORDER BY h.ma_hang;
SELECT extract(year FROM h.ngay_lap) AS nam,
       sum(d.so_luong * d.don_gia_ban) AS doanh_thu
FROM banhang.hoa_don AS h
JOIN banhang.dong_hd AS d ON d.so_hd = h.so_hd
GROUP BY extract(year FROM h.ngay_lap) ORDER BY nam;
