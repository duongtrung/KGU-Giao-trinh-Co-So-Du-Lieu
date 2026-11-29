-- Ví dụ 5.31. Hai bảng riêng thỏa khóa của mình. Khi nối lại,
-- (thi_sinh, chuyen_de) có thể xác định nhiều giáo viên.
WITH giang_day(giao_vien,chuyen_de) AS (
    VALUES ('G1','C1'), ('G2','C1')
), huong_dan(giao_vien,thi_sinh) AS (
    VALUES ('G1','T1'), ('G2','T1')
), tong_hop AS (
    SELECT h.thi_sinh, g.chuyen_de, g.giao_vien
    FROM giang_day AS g JOIN huong_dan AS h USING (giao_vien)
)
SELECT thi_sinh, chuyen_de,
       count(DISTINCT giao_vien) AS so_giao_vien,
       array_agg(DISTINCT giao_vien ORDER BY giao_vien) AS giao_vien
FROM tong_hop
GROUP BY thi_sinh,chuyen_de
HAVING count(DISTINCT giao_vien) > 1;
