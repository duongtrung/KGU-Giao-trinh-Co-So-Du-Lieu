-- TH6.2. Chạy sau bộ nạp năm đoạn ở mục 6.1.1.
BEGIN;
DO $kiem_tra$
DECLARE
    ket_qua text[];
    tich float8;
    d float8;
BEGIN
    IF (SELECT count(*) FROM hoclieu.doan) <> 5 THEN
        RAISE EXCEPTION 'Bộ dữ liệu phải có năm đoạn.';
    END IF;
    SELECT array_agg(ma_doan ORDER BY kc,ma_doan) INTO ket_qua
    FROM (SELECT ma_doan, nhung <=> '[3,4]'::vector AS kc FROM hoclieu.doan
          WHERE hieu_luc AND pham_vi='cong_khai' ORDER BY kc,ma_doan LIMIT 2) AS z;
    IF ket_qua IS DISTINCT FROM ARRAY['A','B'] THEN
        RAISE EXCEPTION 'Sai kết quả chính xác top-2 có bộ lọc: %.', ket_qua;
    END IF;
    SELECT -(nhung <#> '[3,4]'::vector), nhung <=> '[3,4]'::vector INTO tich,d
    FROM hoclieu.doan WHERE ma_doan='B';
    IF tich IS NULL OR d IS NULL OR abs(tich-24.0)>0.000001 OR abs(d-0.04)>0.000001 THEN
        RAISE EXCEPTION 'Tích vô hướng hoặc khoảng cách cosin sai.';
    END IF;
    IF abs(('[4,3]'::vector <-> '[3,4]'::vector) - sqrt(2::float8))>0.000001 THEN
        RAISE EXCEPTION 'Sai khoảng cách Euclid.';
    END IF;
    BEGIN
        INSERT INTO hoclieu.doan VALUES ('Z','Không','cong_khai',true,'[0,0]');
        RAISE EXCEPTION 'Thiếu kiểm tra chuẩn của vectơ.';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    RAISE NOTICE 'Đạt các kiểm tra vectơ, bộ lọc và trị số.';
END
$kiem_tra$;
ROLLBACK;
