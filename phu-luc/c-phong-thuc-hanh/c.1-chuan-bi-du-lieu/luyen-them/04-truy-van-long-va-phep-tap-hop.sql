-- Phụ lục C.1 • Luyện thêm trước khi giải các bài C.1–C.7.
-- Dữ liệu dùng chung trong du-lieu/. Mỗi mục dưới đây là một ví dụ độc lập.

-- Thực hành bổ sung. Tìm sinh viên chưa có bất kỳ đăng ký nào
SELECT s.ma_sv, s.ho_ten
FROM qldiem.sinh_vien AS s
WHERE NOT EXISTS (
    SELECT 1 FROM qldiem.dang_ky AS d
    WHERE d.ma_sv = s.ma_sv
) ORDER BY s.ma_sv;

-- Thực hành bổ sung. Tìm sinh viên đã đăng ký mọi lớp mở trong kỳ 2025-1
SELECT s.ma_sv
FROM qldiem.sinh_vien AS s
WHERE NOT EXISTS (
    SELECT 1 FROM qldiem.lop_hp AS l
    WHERE l.hoc_ky = '2025-1' AND NOT EXISTS (
        SELECT 1 FROM qldiem.dang_ky AS d
        WHERE d.ma_sv = s.ma_sv AND d.ma_lhp = l.ma_lhp
    )
) ORDER BY s.ma_sv;

-- Thực hành bổ sung. Giao và hiệu trên mã định danh
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N01'
INTERSECT
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N02'
ORDER BY ma_sv;
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N01'
EXCEPT
SELECT ma_sv FROM qldiem.dang_ky WHERE ma_lhp = 'N02'
ORDER BY ma_sv;

-- Thực hành bổ sung. Giữ tất cả lớp đồng hạng có số đăng ký lớn nhất
WITH so_luong AS (
    SELECT l.ma_lhp, count(d.ma_sv) AS n
    FROM qldiem.lop_hp AS l
    LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
    GROUP BY l.ma_lhp
)
SELECT ma_lhp, n FROM so_luong
WHERE n = (SELECT max(n) FROM so_luong) ORDER BY ma_lhp;
