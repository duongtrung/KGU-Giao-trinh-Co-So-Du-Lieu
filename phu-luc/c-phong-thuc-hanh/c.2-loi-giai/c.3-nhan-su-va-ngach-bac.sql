-- Phụ lục C.2 • Bài C.3
SELECT ma_nv FROM nhansu.cbgv
WHERE chuc_vu = 'TK' AND he_so >= 3.00 ORDER BY ma_nv;
SELECT ma_nv FROM nhansu.cbgv
WHERE chuc_vu = 'TLGD' AND gioi_tinh = 'M' ORDER BY ma_nv;
SELECT p.ma_ph, count(c.ma_nv) AS so_nguoi
FROM nhansu.phong AS p
LEFT JOIN nhansu.cbgv AS c ON c.ma_ph = p.ma_ph
GROUP BY p.ma_ph ORDER BY p.ma_ph;
SELECT c.ma_ph, c.ma_nv FROM nhansu.cbgv AS c
WHERE c.he_so = (SELECT max(c2.he_so) FROM nhansu.cbgv AS c2
                 WHERE c2.ma_ph = c.ma_ph)
ORDER BY c.ma_ph, c.ma_nv;
SELECT v.ma_dv, count(c.ma_nv) AS so_can_bo
FROM cbvc.don_vi AS v
LEFT JOIN cbvc.can_bo AS c ON c.ma_dv = v.ma_dv
GROUP BY v.ma_dv ORDER BY v.ma_dv;
SELECT c.ma_nv, b.ma_ng, b.bac, b.he_so
FROM cbvc.can_bo AS c
JOIN cbvc.bac_ngach AS b USING (ma_ng, bac)
WHERE c.ma_nv = '1220';
