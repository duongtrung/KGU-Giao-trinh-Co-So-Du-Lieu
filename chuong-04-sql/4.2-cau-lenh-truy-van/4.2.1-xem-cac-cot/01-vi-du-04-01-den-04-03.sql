-- 4.2.1. Cột, bí danh và biểu thức
SET search_path TO sach4, public;

-- Ví dụ 4.1 · ba cột trong danh sách đơn vị.
SELECT madv, tendv, maloai
FROM donvi ORDER BY madv;

-- So sánh với SELECT * trên cùng bảng.
SELECT * FROM donvi ORDER BY madv;

-- Đặt bí danh có phân biệt chữ hoa.
SELECT madv AS "ITEMNO", tendv AS "NAME", maloai AS "KEY"
FROM donvi ORDER BY madv;

-- Đối chiếu phép chia nguyên, chia thập phân, chia dư, lũy thừa và XOR.
SELECT 7/2 AS chia_nguyen, round(7.0/2, 1) AS chia_thap_phan,
       7%2 AS so_du, 2^3 AS luy_thua, 2#3 AS xor_nguyen;

-- So sánh ba giá trị logic khi có NULL.
SELECT 2 NOT IN (1,NULL) AS phu_dinh,
       2 IS DISTINCT FROM NULL AS khac;

-- Ví dụ 4.2 · dùng hệ số 2.340.000 đồng của bài mô phỏng.
SELECT manv, hoten, (hesolg * 2340000)::bigint AS luongcb
FROM cbgv ORDER BY manv;

-- Ví dụ 4.3 · bốn mã chức vụ khác nhau.
SELECT DISTINCT chucvu FROM cbgv ORDER BY chucvu;
