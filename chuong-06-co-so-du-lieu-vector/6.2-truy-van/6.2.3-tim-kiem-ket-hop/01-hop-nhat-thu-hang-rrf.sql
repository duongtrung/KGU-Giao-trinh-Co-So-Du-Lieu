-- Mục 6.2.3. Hai danh sách của cùng một truy vấn, cùng phạm vi truy cập.
-- Hạng bắt đầu từ 1. Chọn c = 2 như bảng tính tay trong giáo trình.
-- Nếu một tài liệu chỉ xuất hiện trong một danh sách, chỉ cộng điểm từ danh sách đó.
WITH tham_so(c) AS (VALUES (2::numeric)),
     danh_sach(kenh, ma_doan, hang) AS (
         VALUES ('tu_khoa','A',1), ('tu_khoa','B',2), ('tu_khoa','C',3),
                ('vecto',  'B',1), ('vecto',  'D',2), ('vecto',  'A',3)
     ),
     hop_nhat AS (
         SELECT ma_doan,
                max(hang) FILTER (WHERE kenh='tu_khoa') AS hang_tu_khoa,
                max(hang) FILTER (WHERE kenh='vecto') AS hang_vecto,
                sum(1 / (c + hang)) AS diem_rrf
         FROM danh_sach CROSS JOIN tham_so
         GROUP BY ma_doan
     )
SELECT ma_doan, hang_tu_khoa, hang_vecto, round(diem_rrf, 3) AS diem_rrf_hien_thi
FROM hop_nhat
ORDER BY diem_rrf DESC, ma_doan;
