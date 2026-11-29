-- 4.2.5. Điều kiện trên nhóm
SET search_path TO sach4, public;

-- Ví dụ 4.12 · lọc nhóm bằng HAVING sau khi tính MAX.
SELECT maph, max(hesolg) AS cao_nhat FROM cbgv
GROUP BY maph HAVING max(hesolg) > 3.0 ORDER BY maph;
