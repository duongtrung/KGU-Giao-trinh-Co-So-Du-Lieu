-- Ví dụ 3.16. Ba bộ của R, hai bộ của S.
WITH r(a,b,c) AS (
    VALUES ('a1','b1','c1'), ('a2','b2','c2'), ('a3','b3','c3')
), s(d,e,f) AS (
    VALUES ('d1','e1','f1'), ('d2','e2','f2')
)
SELECT a,b,c,d,e,f
FROM r CROSS JOIN s
ORDER BY a,d;
