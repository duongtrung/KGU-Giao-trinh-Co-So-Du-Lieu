-- Phụ lục C.1 • Luyện thêm trước khi giải các bài C.1–C.7.
-- Dữ liệu dùng chung trong du-lieu/. Mỗi mục dưới đây là một ví dụ độc lập.

-- Thực hành bổ sung. Khôi phục tên học phần từ một lượt đăng ký
SELECT d.ma_sv, s.ho_ten, h.ten_hp, l.hoc_ky, d.diem
FROM qldiem.dang_ky AS d
JOIN qldiem.sinh_vien AS s ON s.ma_sv = d.ma_sv
JOIN qldiem.lop_hp AS l ON l.ma_lhp = d.ma_lhp
JOIN qldiem.hoc_phan AS h ON h.ma_hp = l.ma_hp
WHERE d.ma_sv = 'SV03' ORDER BY l.hoc_ky, l.ma_lhp;

-- Thực hành bổ sung. Nối theo mã ngạch của cán bộ
SELECT c.ma_nv, n.ma_ng, n.ten_ng, b.he_so
FROM cbvc.can_bo AS c
JOIN cbvc.ngach AS n ON n.ma_ng = c.ma_ng
JOIN cbvc.bac_ngach AS b
  ON b.ma_ng = c.ma_ng AND b.bac = c.bac
WHERE n.ma_ng = '01003' ORDER BY c.ma_nv;

-- Thực hành bổ sung. Giữ sinh viên khi chưa có đăng ký đạt yêu cầu
SELECT s.ma_sv, d.ma_lhp, d.diem
FROM qldiem.sinh_vien AS s
LEFT JOIN qldiem.dang_ky AS d
  ON d.ma_sv = s.ma_sv AND d.diem >= 8
ORDER BY s.ma_sv, d.ma_lhp;

-- Thực hành bổ sung. Bảng tổng hợp theo lớp học phần
SELECT l.ma_lhp, count(d.ma_sv) AS da_dang_ky,
       count(d.diem) AS da_co_diem,
       round(avg(d.diem), 2) AS diem_tb
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
GROUP BY l.ma_lhp ORDER BY l.ma_lhp;

-- Thực hành bổ sung. Tính điểm trung bình có trọng số theo học kỳ
SELECT d.ma_sv, l.hoc_ky,
       round(sum(d.diem * h.so_tc) / sum(h.so_tc), 2) AS dtb
FROM qldiem.dang_ky AS d
JOIN qldiem.lop_hp AS l ON l.ma_lhp = d.ma_lhp
JOIN qldiem.hoc_phan AS h ON h.ma_hp = l.ma_hp
WHERE d.diem IS NOT NULL
GROUP BY d.ma_sv, l.hoc_ky ORDER BY d.ma_sv, l.hoc_ky;
