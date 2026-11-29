-- Mở hai cửa sổ psql nối cùng CSDL UTF8 thực hành, sau khi nạp du-lieu/01-quan-ly-diem.sql.
-- Chạy tệp này ở A. Phiên mở giao dịch, yêu cầu chạy 03-phien-b-cap-nhat-co-dieu-kien.sql ở B.
-- Nhấn Enter tại A sau khi B đã gửi UPDATE và đang chờ.
BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE qldiem.dang_ky SET diem = 7.5
WHERE ma_sv = 'SV02' AND ma_lhp = 'N01' AND diem IS NULL RETURNING *;
\prompt 'Khi B đang chờ, nhấn Enter để A kết thúc giao dịch: ' tiep_tuc
-- Mặc định COMMIT. Chạy psql với -v huy=on để thực hiện nhánh ROLLBACK.
\if :{?huy}
  \if :huy
    ROLLBACK;
  \else
    COMMIT;
  \endif
\else
  COMMIT;
\endif
