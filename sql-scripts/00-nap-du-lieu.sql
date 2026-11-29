-- Nạp từng bộ mẫu còn thiếu. Các lược đồ có sẵn được giữ nguyên.
\set ON_ERROR_STOP on
\pset pager off
SELECT pg_advisory_lock(17180, 26180);

-- qldiem
SELECT to_regnamespace('qldiem') IS NULL AS nap \gset
\if :nap
  \echo Nạp qldiem
  \ir ../du-lieu/01-quan-ly-diem.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['lop', 'sinh_vien', 'hoc_phan', 'lop_hp', 'dang_ky']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'qldiem', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ qldiem đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của qldiem.
\endif

-- nhansu
SELECT to_regnamespace('nhansu') IS NULL AS nap \gset
\if :nap
  \echo Nạp nhansu
  \ir ../du-lieu/02-nhan-su.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['phong', 'chuc_vu', 'cbgv']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'nhansu', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ nhansu đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của nhansu.
\endif

-- cbvc
SELECT to_regnamespace('cbvc') IS NULL AS nap \gset
\if :nap
  \echo Nạp cbvc
  \ir ../du-lieu/03-can-bo-vien-chuc.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['loai_dv', 'don_vi', 'ngach', 'bac_ngach', 'can_bo']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'cbvc', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ cbvc đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của cbvc.
\endif

-- banhang
SELECT to_regnamespace('banhang') IS NULL AS nap \gset
\if :nap
  \echo Nạp banhang
  \ir ../du-lieu/04-ban-hang.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['hang', 'hoa_don', 'dong_hd']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'banhang', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ banhang đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của banhang.
\endif

-- sach4
SELECT to_regnamespace('sach4') IS NULL AS nap \gset
\if :nap
  \echo Nạp sach4
  \ir ../chuong-04-sql/4.1-gioi-thieu/don-vi-va-can-bo/01-du-lieu-sach4.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['chucvu', 'cbgv', 'loaidv', 'donvi', 'ngach', 'ngachblg', 'cbvc']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'sach4', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ sach4 đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của sach4.
\endif

-- diem_hoc_phan
SELECT to_regnamespace('diem_hoc_phan') IS NULL AS nap \gset
\if :nap
  \echo Nạp diem_hoc_phan
  \ir ../chuong-04-sql/bai-tap-thuc-hanh/03-quan-ly-diem/01-du-lieu-diem-hoc-phan.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['khoa', 'nganh', 'lop', 'tinh', 'xa', 'sinhvien', 'hocphan', 'dangky']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'diem_hoc_phan', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ diem_hoc_phan đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của diem_hoc_phan.
\endif

-- cong_trinh
SELECT to_regnamespace('cong_trinh') IS NULL AS nap \gset
\if :nap
  \echo Nạp cong_trinh
  \ir ../chuong-04-sql/bai-tap/01-cong-trinh/01-du-lieu-cong-trinh.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['phongban', 'nhanvien', 'congtrinh', 'phancong']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'cong_trinh', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ cong_trinh đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của cong_trinh.
\endif

-- dat_hang
SELECT to_regnamespace('dat_hang') IS NULL AS nap \gset
\if :nap
  \echo Nạp dat_hang
  \ir ../chuong-04-sql/bai-tap/02-dat-hang/01-du-lieu-dat-hang.sql
\else
  DO $kiem_tra$
  DECLARE bang_thieu text;
  BEGIN
    SELECT string_agg(t, ', ' ORDER BY t) INTO bang_thieu FROM unnest(ARRAY['khach_hang', 'don_dh', 'hoa_don', 'hang', 'yeu_cau', 'ban']) AS d(t)
    WHERE to_regclass(format('%I.%I', 'dat_hang', t)) IS NULL;
    IF bang_thieu IS NOT NULL THEN
      RAISE EXCEPTION 'Lược đồ dat_hang đã tồn tại nhưng thiếu các bảng mẫu: %. Hãy dùng cơ sở dữ liệu thực hành riêng.', bang_thieu;
    END IF;
  END $kiem_tra$;
  \echo Giữ dữ liệu hiện có của dat_hang.
\endif

SELECT pg_advisory_unlock(17180, 26180);
