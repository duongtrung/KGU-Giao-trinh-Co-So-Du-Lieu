-- Phụ lục C.2 • Bài C.6
BEGIN;
INSERT INTO qldiem.lop_hp VALUES ('N05','TH101','2026-1');
INSERT INTO qldiem.dang_ky VALUES ('SV03','N05',3);
SELECT DISTINCT ON (d.ma_sv, l.ma_hp)
       d.ma_sv, l.ma_hp, l.hoc_ky, d.diem
FROM qldiem.dang_ky AS d
JOIN qldiem.lop_hp AS l ON l.ma_lhp = d.ma_lhp
WHERE d.diem IS NOT NULL
ORDER BY d.ma_sv, l.ma_hp, l.hoc_ky DESC, d.ma_lhp DESC;
SELECT max(d.diem) AS diem_cao_nhat
FROM qldiem.dang_ky AS d
JOIN qldiem.lop_hp AS l ON l.ma_lhp = d.ma_lhp
WHERE d.ma_sv = 'SV03' AND l.ma_hp = 'TH101';
ROLLBACK;
