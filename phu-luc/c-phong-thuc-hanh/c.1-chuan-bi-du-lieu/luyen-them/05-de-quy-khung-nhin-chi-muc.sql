-- Phụ lục C.1 • Luyện thêm trước khi giải các bài C.1–C.7.
-- Dữ liệu dùng chung trong du-lieu/. Mỗi mục dưới đây là một ví dụ độc lập.

-- Thực hành bổ sung. Lần theo chuỗi học phần tiên quyết
WITH RECURSIVE can_hoc(truoc, sau) AS (
    VALUES ('TH101','TH102'), ('TH102','TH103')
), tien_quyet(ma_hp) AS (
    SELECT truoc FROM can_hoc WHERE sau = 'TH103'
    UNION
    SELECT c.truoc FROM can_hoc AS c
    JOIN tien_quyet AS t ON c.sau = t.ma_hp
)
SELECT ma_hp FROM tien_quyet ORDER BY ma_hp;

-- Thực hành bổ sung. Thử khung nhìn thống kê và chỉ mục theo lớp học phần
BEGIN;
CREATE VIEW qldiem.v_si_so_thu AS
SELECT l.ma_lhp, count(d.ma_sv) AS si_so
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
GROUP BY l.ma_lhp;
CREATE INDEX dk_lhp_thu ON qldiem.dang_ky (ma_lhp);
SELECT * FROM qldiem.v_si_so_thu ORDER BY ma_lhp;
EXPLAIN SELECT * FROM qldiem.dang_ky WHERE ma_lhp = 'N01';
ROLLBACK;
