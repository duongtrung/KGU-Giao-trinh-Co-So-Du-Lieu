-- Truy vấn kiểm tra của bài thực hành tổng hợp trong Phụ lục A.

-- A.3. Thống kê số lượt đã đăng ký, đã chấm và đang chờ của từng lớp học phần.
SELECT l.ma_lhp,
       count(d.ma_sv) AS so_dang_ky,
       count(d.diem) AS so_co_diem,
       count(d.ma_sv) - count(d.diem) AS so_cho
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
GROUP BY l.ma_lhp
ORDER BY l.ma_lhp;
