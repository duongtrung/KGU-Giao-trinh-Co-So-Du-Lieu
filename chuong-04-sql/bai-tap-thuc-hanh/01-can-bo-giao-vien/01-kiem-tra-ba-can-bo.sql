-- Bài thực hành 1. Đối chiếu ba cán bộ

-- Hai trưởng khoa 107 và 108, trợ lý giảng dạy 217.
SET search_path TO sach4, public;
SELECT manv, hoten, chucvu, gioitinh
FROM cbgv WHERE manv IN ('107','108','217') ORDER BY manv;
