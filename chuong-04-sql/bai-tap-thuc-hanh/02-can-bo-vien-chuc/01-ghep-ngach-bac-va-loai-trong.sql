SET search_path TO sach4, public;
-- Thực hành 2. Cần cả mã ngạch và bậc để gán hệ số đúng cho mỗi người.
SELECT c.manv,b.hesolg FROM cbvc c JOIN ngachblg b
ON b.mang=c.mang AND b.bac=c.bac
WHERE c.mang='01003' ORDER BY c.manv;
-- Mã 6 là loại chưa có đơn vị.
SELECT l.maloai,l.tenloai FROM loaidv l
WHERE NOT EXISTS (SELECT 1 FROM donvi d WHERE d.maloai=l.maloai);
