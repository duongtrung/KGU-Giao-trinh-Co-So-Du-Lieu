-- Mục 6.2.4, TH6.3. Cần pgvector đã kích hoạt.
-- Thí nghiệm tái lập được khi đã bật pgvector. Không cần mô hình/API.
-- Cố định dữ liệu, lọc và truy vấn; kế hoạch/recall/thời gian phụ thuộc môi trường.
BEGIN;
CREATE TEMP TABLE danh_gia_doan (
    id integer PRIMARY KEY, cong_khai boolean NOT NULL, nhung vector(3) NOT NULL
);
INSERT INTO danh_gia_doan
SELECT i, i % 5 <> 0,
       ARRAY[sin(i::float8), cos(i::float8 * 0.137),
             1.0 + i::float8 / 2500.0]::vector(3)
FROM generate_series(1,2000) AS g(i);
CREATE TEMP TABLE tap_hoi (id text PRIMARY KEY, q vector(3) NOT NULL);
INSERT INTO tap_hoi VALUES ('Q1','[1,0,1]'),('Q2','[-1,1,1]'),('Q3','[0,1,2]');
ANALYZE danh_gia_doan;
CREATE TEMP TABLE tra_ve (
    cau_hinh text, hoi text, doan integer,
    PRIMARY KEY (cau_hinh, hoi, doan)
);
-- Ghi loại quét của cùng truy vấn lọc và giới hạn top-5 cho từng câu hỏi.
CREATE TEMP TABLE nhat_ky_quet (
    cau_hinh text, cau_hoi text, loai_quet text, ten_chi_muc text,
    PRIMARY KEY (cau_hinh, cau_hoi)
);
CREATE FUNCTION pg_temp.ghi_loai_quet(cau_hinh text, thu_tu_chuan boolean)
RETURNS void LANGUAGE plpgsql AS $ghi$
DECLARE
    h record;
    ke_hoach jsonb;
    nut_quet jsonb;
    lenh text;
BEGIN
    lenh := 'EXPLAIN (FORMAT JSON) SELECT d.id FROM danh_gia_doan AS d '
         || 'WHERE d.cong_khai ORDER BY d.nhung <=> $1'
         || CASE WHEN thu_tu_chuan THEN ', d.id' ELSE '' END
         || ' LIMIT 5';
    FOR h IN SELECT id, q FROM tap_hoi ORDER BY id LOOP
        EXECUTE lenh INTO ke_hoach USING h.q;
        WITH RECURSIVE nut(kh) AS (
            SELECT ke_hoach->0->'Plan'
            UNION ALL
            SELECT nhanh FROM nut
            CROSS JOIN LATERAL jsonb_array_elements(nut.kh->'Plans') AS con(nhanh)
        )
        SELECT kh INTO STRICT nut_quet FROM nut
        WHERE kh->>'Relation Name' = 'danh_gia_doan';
        INSERT INTO nhat_ky_quet VALUES
            (cau_hinh, h.id, nut_quet->>'Node Type', nut_quet->>'Index Name');
    END LOOP;
END
$ghi$;

-- Chưa có chỉ mục vectơ: chuẩn chính xác. Mã dùng để phá hòa.
SELECT pg_temp.ghi_loai_quet('exact', true);
INSERT INTO tra_ve
SELECT 'exact', h.id, k.id FROM tap_hoi AS h
CROSS JOIN LATERAL (
    SELECT d.id FROM danh_gia_doan AS d WHERE d.cong_khai
    ORDER BY d.nhung <=> h.q, d.id LIMIT 5
) AS k;
CREATE INDEX tn_hnsw ON danh_gia_doan USING hnsw (nhung vector_cosine_ops)
WITH (m = 8, ef_construction = 48);
-- Chỉ dùng trong giao dịch thí nghiệm để quan sát đường truy cập ANN.
SET LOCAL enable_seqscan = off;
SET LOCAL hnsw.ef_search = 12;
EXPLAIN (ANALYZE, BUFFERS)
SELECT id FROM danh_gia_doan WHERE cong_khai
ORDER BY nhung <=> '[1,0,1]'::vector LIMIT 5;
SELECT pg_temp.ghi_loai_quet('hnsw_12', false);
INSERT INTO tra_ve
SELECT 'hnsw_12', h.id, k.id FROM tap_hoi AS h
CROSS JOIN LATERAL (
    SELECT d.id FROM danh_gia_doan AS d WHERE d.cong_khai
    ORDER BY d.nhung <=> h.q LIMIT 5
) AS k;
SET LOCAL hnsw.ef_search = 80;
SELECT pg_temp.ghi_loai_quet('hnsw_80', false);
INSERT INTO tra_ve
SELECT 'hnsw_80', h.id, k.id FROM tap_hoi AS h
CROSS JOIN LATERAL (
    SELECT d.id FROM danh_gia_doan AS d WHERE d.cong_khai
    ORDER BY d.nhung <=> h.q LIMIT 5
) AS k;
DROP INDEX tn_hnsw;
CREATE INDEX tn_ivf ON danh_gia_doan USING ivfflat (nhung vector_cosine_ops)
WITH (lists = 32);
SET LOCAL ivfflat.probes = 2;
EXPLAIN (ANALYZE, BUFFERS)
SELECT id FROM danh_gia_doan WHERE cong_khai
ORDER BY nhung <=> '[1,0,1]'::vector LIMIT 5;
SELECT pg_temp.ghi_loai_quet('ivf_2', false);
INSERT INTO tra_ve
SELECT 'ivf_2', h.id, k.id FROM tap_hoi AS h
CROSS JOIN LATERAL (
    SELECT d.id FROM danh_gia_doan AS d WHERE d.cong_khai
    ORDER BY d.nhung <=> h.q LIMIT 5
) AS k;
SET LOCAL ivfflat.probes = 8;
SELECT pg_temp.ghi_loai_quet('ivf_8', false);
INSERT INTO tra_ve
SELECT 'ivf_8', h.id, k.id FROM tap_hoi AS h
CROSS JOIN LATERAL (
    SELECT d.id FROM danh_gia_doan AS d WHERE d.cong_khai
    ORDER BY d.nhung <=> h.q LIMIT 5
) AS k;
SET LOCAL enable_seqscan = on;
-- Dùng lưới cấu hình x câu hỏi để không mất hàng có 0 kết quả.
WITH cau_hinh(ten) AS (VALUES ('hnsw_12'),('hnsw_80'),('ivf_2'),('ivf_8')),
     chuan AS (SELECT hoi, count(*) AS n FROM tra_ve
               WHERE cau_hinh = 'exact' GROUP BY hoi)
SELECT c.ten AS cau_hinh, h.id AS cau_hoi, n AS so_chuan,
       count(a.doan) AS so_tra, count(e.doan) AS so_chung,
       round(count(e.doan)::numeric / nullif(n,0), 3) AS recall_5
FROM cau_hinh AS c CROSS JOIN tap_hoi AS h JOIN chuan ON chuan.hoi = h.id
LEFT JOIN tra_ve AS a ON a.hoi = h.id AND a.cau_hinh = c.ten
LEFT JOIN tra_ve AS e ON e.hoi = a.hoi AND e.doan = a.doan AND e.cau_hinh = 'exact'
GROUP BY c.ten, h.id, n ORDER BY c.ten, h.id;
SELECT hoi, cau_hinh, array_agg(doan ORDER BY doan) AS tap_ma
FROM tra_ve GROUP BY hoi, cau_hinh ORDER BY hoi, cau_hinh;
-- Đối chiếu theo (cau_hinh, cau_hoi) với bảng recall ở trên.
SELECT cau_hinh, cau_hoi, loai_quet, ten_chi_muc
FROM nhat_ky_quet
ORDER BY cau_hinh, cau_hoi;
ROLLBACK;
