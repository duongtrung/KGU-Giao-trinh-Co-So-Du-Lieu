-- Bài tự luận 2. Chỉ hóa đơn 100 thỏa, với tổng 60.000.000 đồng.
SET search_path TO dat_hang, public;
SELECT h.stt_hd,sum(b.so_lg_ban*b.gia_ban) AS tri_gia
FROM hoa_don h JOIN ban b USING (stt_hd)
WHERE h.ngay_hd>=DATE '2025-01-01' AND h.ngay_hd<DATE '2026-01-01'
GROUP BY h.stt_hd HAVING sum(b.so_lg_ban*b.gia_ban)>50000000;
