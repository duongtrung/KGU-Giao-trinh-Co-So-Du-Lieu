-- Ví dụ 6.1, Bài TH6.1. Mở giao dịch, tạo bốn vectơ ba chiều rồi xét Q1, Q2.
-- Mục 6.2.2 dùng tiếp bảng tạm trong cùng kết nối. Tệp chay-vi-du-6-1-va-6-2.sql ghép hai phần.
BEGIN;
CREATE EXTENSION IF NOT EXISTS vector;

CREATE TEMP TABLE hoc_lieu_vd (
    id integer PRIMARY KEY,
    nhung vector(3) NOT NULL CHECK (vector_norm(nhung) > 0),
    chu_de text NOT NULL
);

INSERT INTO hoc_lieu_vd VALUES
    (1, '[1,0,0]',     'csdl'),
    (2, '[0.8,0.6,0]', 'csdl'),
    (3, '[0,1,0]',     'khac'),
    (4, '[-1,0,0]',    'khac');

SELECT id, round((1 - (nhung <=> '[1,0,0]'))::numeric, 3) AS cosin
FROM hoc_lieu_vd
ORDER BY nhung <=> '[1,0,0]', id
LIMIT 3;

WITH truy_van(ten, q) AS (
    VALUES ('Q1','[1,0,0]'::vector), ('Q2','[0,1,0]'::vector)
)
SELECT t.ten, k.id, round(k.kc::numeric, 3) AS khoang_cach
FROM truy_van AS t
CROSS JOIN LATERAL (
    SELECT h.id, h.nhung <=> t.q AS kc
    FROM hoc_lieu_vd AS h
    ORDER BY h.nhung <=> t.q, h.id LIMIT 3
) AS k
ORDER BY t.ten, k.kc, k.id;
