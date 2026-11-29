-- 4.3. Hàm ngày và chuỗi ký tự

-- Trong UTF8, kết quả lần lượt là 4 ngày, 1 ký tự và 2 byte.
SELECT DATE '2026-01-03' - DATE '2025-12-30' AS so_ngay,
       char_length('Đ') AS ky_tu, octet_length('Đ') AS so_byte;

-- Giờ, phút, giây và ngày tháng trên một thời điểm có giá trị cố định.
SELECT extract(year FROM d) AS nam, extract(month FROM d) AS thang,
       extract(day FROM d) AS ngay, extract(hour FROM d) AS gio,
       extract(minute FROM d) AS phut, extract(second FROM d) AS giay
FROM (VALUES (TIMESTAMP '2026-01-03 08:15:30')) AS v(d);
SELECT left('Kiên Giang', 4), right('Kiên Giang', 5),
       substring('Kiên Giang' FROM 6 FOR 5),
       to_char(DATE '2025-12-19', 'DD/MM/YYYY');
