-- 4.2.4. Hàm kết tập và GROUP BY
SET search_path TO sach4, public;

-- Kết quả mẫu: ba dòng, hai điểm đã nhập và điểm trung bình 6,00.
SELECT count(*) AS so_dong, count(diem) AS da_nhap,
       round(avg(diem),2) AS trung_binh
FROM (VALUES (8::numeric), (NULL), (4)) AS m(diem);

-- Ví dụ 4.9 · lương cao nhất và thấp nhất trên toàn bảng.
SELECT max(hesolg) AS cao_nhat, min(hesolg) AS thap_nhat FROM ngachblg;

-- Ví dụ 4.10 · chỉ xét ngạch 01004.
SELECT max(hesolg) AS cao_nhat, min(hesolg) AS thap_nhat
FROM ngachblg WHERE mang = '01004';

-- Ví dụ 4.11 · số cán bộ và hệ số trung bình theo phòng.
SELECT maph, count(*) AS so_cb, round(avg(hesolg), 2) AS he_so_tb
FROM cbgv GROUP BY maph ORDER BY maph;
