-- Thực hành bổ sung. Từ hai danh mục đến danh sách lớp học phần
SELECT l.ma_lhp, h.ma_hp, h.ten_hp, l.hoc_ky
FROM qldiem.lop_hp AS l
JOIN qldiem.hoc_phan AS h ON h.ma_hp = l.ma_hp
ORDER BY l.ma_lhp;

-- Thực hành bổ sung. Nhân viên chưa có người phụ trách
WITH nv(ma_nv, ten, dia_chi, ma_pt) AS (
  VALUES ('n1','An','Q1',NULL), ('n2','Bình','Q1','n1'),
         ('n3','Dung','Q5','n1'), ('n4','Bình','Q5','n2')
)
SELECT n.ma_nv, n.ten, n.dia_chi, p.ten AS nguoi_phu_trach
FROM nv AS n LEFT JOIN nv AS p ON n.ma_pt = p.ma_nv
ORDER BY n.ma_nv;

-- Thực hành bổ sung. Giữ lớp chưa có điểm hay chỉ giữ lớp có điểm
SELECT l.ma_lhp, d.ma_sv, d.diem
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d
  ON l.ma_lhp = d.ma_lhp AND d.diem IS NOT NULL
ORDER BY l.ma_lhp, d.ma_sv;
