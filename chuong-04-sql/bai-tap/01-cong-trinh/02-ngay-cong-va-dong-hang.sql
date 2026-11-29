-- Bài tự luận 1. Số ngày công của mọi công trình: X = 48, Y = 0.
SET search_path TO cong_trinh, public;
SELECT c.mact,c.tenct,coalesce(sum(p.slngaycong),0) AS tongngaycong
FROM congtrinh c LEFT JOIN phancong p ON c.mact=p.mact
GROUP BY c.mact,c.tenct ORDER BY c.mact;
-- Kể cả đồng hạng cao nhất: N1 và N2.
SELECT manv,hoten,luong FROM nhanvien
WHERE luong=(SELECT max(luong) FROM nhanvien) ORDER BY manv;
