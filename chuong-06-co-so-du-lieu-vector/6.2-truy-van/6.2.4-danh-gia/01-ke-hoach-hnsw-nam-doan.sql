-- Mục 6.2.4. Nạp bộ học liệu A–E trước. Thảo luận vì sao bảng năm hàng có thể dùng quét tuần tự.
BEGIN;
CREATE INDEX doan_hnsw_thu ON hoclieu.doan
USING hnsw (nhung vector_cosine_ops)
WITH (m = 8, ef_construction = 48);
ANALYZE hoclieu.doan;
SET LOCAL hnsw.ef_search = 40;
EXPLAIN (ANALYZE, BUFFERS)
SELECT ma_doan FROM hoclieu.doan
WHERE pham_vi = 'cong_khai' AND hieu_luc
ORDER BY nhung <=> '[3,4]'::vector LIMIT 2;
ROLLBACK;
