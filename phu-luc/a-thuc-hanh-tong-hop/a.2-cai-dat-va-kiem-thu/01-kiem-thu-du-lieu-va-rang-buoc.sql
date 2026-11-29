-- Kiểm tra bộ dữ liệu ban đầu và một số kết quả mốc. Chạy sau 01, 02, 02b, 03.
-- Mọi phép thử thay đổi dữ liệu đều nằm trong giao dịch kết thúc ROLLBACK.
BEGIN;
DO $kiem_tra$
BEGIN
    IF (SELECT count(*) FROM qldiem.sinh_vien) <> 4
       OR (SELECT count(*) FROM qldiem.dang_ky) <> 6
       OR (SELECT count(diem) FROM qldiem.dang_ky) <> 5
       OR (SELECT sum(diem) FROM qldiem.dang_ky) IS DISTINCT FROM 34 THEN
        RAISE EXCEPTION 'Sai số sinh viên, đăng ký, số điểm hoặc tổng điểm.';
    END IF;
    IF (SELECT count(DISTINCT ho_ten) FROM qldiem.sinh_vien) <> 3 THEN
        RAISE EXCEPTION 'Thiếu ca trùng tên.';
    END IF;
    IF (SELECT array_agg(ma_sv ORDER BY ma_sv) FROM qldiem.sinh_vien AS s
        WHERE NOT EXISTS (SELECT 1 FROM qldiem.dang_ky AS d WHERE d.ma_sv = s.ma_sv))
        IS DISTINCT FROM ARRAY['SV04'] THEN
        RAISE EXCEPTION 'Sai kết quả truy vấn không tồn tại.';
    END IF;
    IF (SELECT array_agg(ma_sv ORDER BY ma_sv) FROM qldiem.sinh_vien AS s
        WHERE NOT EXISTS (SELECT 1 FROM qldiem.lop_hp AS l WHERE l.hoc_ky = '2025-1'
          AND NOT EXISTS (SELECT 1 FROM qldiem.dang_ky AS d
                          WHERE d.ma_sv = s.ma_sv AND d.ma_lhp = l.ma_lhp)))
        IS DISTINCT FROM ARRAY['SV01','SV02'] THEN
        RAISE EXCEPTION 'Sai phép chia trên QLDIEM.';
    END IF;
    IF (SELECT array_agg(n ORDER BY ma_lhp) FROM (
        SELECT l.ma_lhp, count(d.ma_sv) AS n FROM qldiem.lop_hp AS l
        LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp GROUP BY l.ma_lhp
    ) AS x) IS DISTINCT FROM ARRAY[3,2,1,0]::bigint[] THEN
        RAISE EXCEPTION 'Sai sĩ số khi có lớp rỗng.';
    END IF;
    IF (SELECT round(sum(d.diem * h.so_tc) / sum(h.so_tc),2)
        FROM qldiem.dang_ky AS d JOIN qldiem.lop_hp AS l USING (ma_lhp)
        JOIN qldiem.hoc_phan AS h USING (ma_hp)
        WHERE d.ma_sv='SV01' AND d.diem IS NOT NULL) IS DISTINCT FROM 7.43 THEN
        RAISE EXCEPTION 'Sai điểm trung bình theo tín chỉ.';
    END IF;
    IF (SELECT array_agg(ma_nv ORDER BY ma_nv) FROM nhansu.cbgv WHERE chuc_vu='TK')
         IS DISTINCT FROM ARRAY['107','108']
       OR (SELECT gioi_tinh FROM nhansu.cbgv WHERE ma_nv='217') IS DISTINCT FROM 'M' THEN
        RAISE EXCEPTION 'Dữ liệu CBGV khác quy ước chung.';
    END IF;
    IF (SELECT array_agg(n ORDER BY ma_dv) FROM (
        SELECT v.ma_dv, count(c.ma_nv) AS n FROM cbvc.don_vi AS v
        LEFT JOIN cbvc.can_bo AS c ON c.ma_dv=v.ma_dv GROUP BY v.ma_dv
    ) AS x) IS DISTINCT FROM ARRAY[0,5,4,3,0]::bigint[]
       OR (SELECT count(*) FROM cbvc.loai_dv WHERE ma_loai=6) <> 1
       OR (SELECT b.he_so FROM cbvc.can_bo AS c JOIN cbvc.bac_ngach AS b USING (ma_ng,bac)
           WHERE c.ma_nv='1220') IS DISTINCT FROM 5.20 THEN
        RAISE EXCEPTION 'Sai bảng cán bộ, ngạch–bậc hoặc đơn vị.';
    END IF;
    IF (SELECT sum(so_luong * don_gia_ban) FROM banhang.dong_hd WHERE so_hd='HD01')
       IS DISTINCT FROM 150000 THEN
        RAISE EXCEPTION 'Sai giá đã chốt ở dòng hóa đơn.';
    END IF;
    IF char_length('Đ') <> 1 OR octet_length('Đ') <> 2
       OR 7/2 <> 3 OR 7%2 <> 1 OR 2^3 <> 8 OR (6 # 3) <> 5 THEN
        RAISE EXCEPTION 'Sai toán tử hoặc mã hóa UTF8.';
    END IF;
    -- Mỗi khối dưới đây phải nhận đúng loại lỗi; tự báo lỗi nếu lệnh vô tình thành công.
    BEGIN
        INSERT INTO qldiem.dang_ky VALUES ('SV01','N01',8);
        RAISE EXCEPTION 'Khóa chính ghép chưa ngăn đăng ký trùng.';
    EXCEPTION WHEN unique_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO qldiem.dang_ky VALUES ('SV_KHONG_CO','N01',8);
        RAISE EXCEPTION 'Khóa ngoại chưa chặn sinh viên không tồn tại.';
    EXCEPTION WHEN foreign_key_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO qldiem.dang_ky VALUES ('SV04','N01',11);
        RAISE EXCEPTION 'CHECK chưa chặn điểm ngoài thang.';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO qldiem.hoc_phan VALUES ('HP01','Mã ngắn',3);
        RAISE EXCEPTION 'CHECK chưa chặn mã học phần sai miền.';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO cbvc.don_vi VALUES ('TST','Đơn vị thử',7);
        RAISE EXCEPTION 'Khóa ngoại chưa chặn mã loại 7.';
    EXCEPTION WHEN foreign_key_violation THEN NULL;
    END;
    UPDATE qldiem.sinh_vien SET ma_sv='SV01X' WHERE ma_sv='SV01';
    IF (SELECT count(*) FROM qldiem.dang_ky WHERE ma_sv='SV01X') <> 2 THEN
        RAISE EXCEPTION 'Cập nhật khóa không lan truyền đến hai đăng ký.';
    END IF;
    RAISE NOTICE 'Đạt các kiểm tra SQL quan hệ và ràng buộc.';
END
$kiem_tra$;
ROLLBACK;
