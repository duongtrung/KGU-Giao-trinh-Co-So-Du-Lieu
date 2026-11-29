-- Phụ lục C.2 • Bài C.1
SELECT count(*) AS so_luot, count(diem) AS da_co_diem,
       avg(diem) AS diem_trung_binh FROM qldiem.dang_ky;
