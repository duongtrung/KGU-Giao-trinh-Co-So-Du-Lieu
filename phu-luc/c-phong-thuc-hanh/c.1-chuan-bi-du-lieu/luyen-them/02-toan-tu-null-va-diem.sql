-- Phụ lục C.1 • Luyện thêm trước khi giải các bài C.1–C.7.
-- Dữ liệu dùng chung trong du-lieu/. Mỗi mục dưới đây là một ví dụ độc lập.

-- Thực hành bổ sung. Xếp điểm đã công bố theo thứ tự giảm dần
SELECT ma_sv, ma_lhp, diem
FROM qldiem.dang_ky
WHERE diem IS NOT NULL
ORDER BY diem DESC, ma_sv, ma_lhp LIMIT 3;

-- Thực hành bổ sung. Kiểm tra toán tử, hàm chuỗi và hằng ngày
SELECT 7 / 2 AS chia_nguyen, 7.0 / 2 AS chia_thuc,
       7 % 2 AS so_du, 2 ^ 3 AS luy_thua, 6 # 3 AS xor_bit;
SELECT char_length('Đ') AS ky_tu, length('Đ') AS do_dai,
       octet_length('Đ') AS so_byte,
       DATE '2026-01-03' - DATE '2025-12-30' AS so_ngay;

-- Thực hành bổ sung. Hiển thị điểm chờ công bố và làm rõ kiểu dữ liệu
SELECT ma_sv, ma_lhp,
       COALESCE(CAST(diem AS text), 'Chờ điểm') AS hien_thi,
       CASE WHEN diem IS NULL THEN 'Chưa xét'
            WHEN diem >= 5 THEN 'Đạt'
            ELSE 'Chưa đạt' END AS danh_gia
FROM qldiem.dang_ky WHERE ma_lhp = 'N01'
ORDER BY ma_sv;
