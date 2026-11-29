-- 4.3. Hàm số học và chuyển kiểu

SELECT abs(-3), sqrt(81::numeric), ln(1::numeric), log(100::numeric),
       log(2::numeric, 8::numeric), exp(0::numeric), sign(-3),
       round(3.145::numeric, 2), cos(radians(60));
SELECT cast('12.50' AS numeric) AS gia,
       coalesce(NULL::text, 'Chưa có điểm') AS trang_thai;
