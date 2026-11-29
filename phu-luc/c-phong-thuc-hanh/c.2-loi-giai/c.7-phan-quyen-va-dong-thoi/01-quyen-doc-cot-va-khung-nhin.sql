-- Tài khoản cần quyền tạo vai trò và quyền của chủ sở hữu đối tượng thực hành.

-- Giới hạn quyền đọc
BEGIN;
CREATE ROLE gt_doc_danh_muc NOLOGIN;
GRANT USAGE ON SCHEMA qldiem TO gt_doc_danh_muc;
GRANT SELECT (ma_hp, ten_hp) ON qldiem.hoc_phan TO gt_doc_danh_muc;
REVOKE SELECT (ma_hp, ten_hp) ON qldiem.hoc_phan FROM gt_doc_danh_muc;
ROLLBACK;

-- Cấp quyền đọc khung nhìn trong một giao dịch thực hành
BEGIN;
CREATE ROLE kgu_doc_thu NOLOGIN;
CREATE VIEW qldiem.v_quy_mo_thu AS
SELECT ma_lhp, count(*) AS so_luot
FROM qldiem.dang_ky GROUP BY ma_lhp;

-- Phiên bản trên tổng hợp những lớp có đăng ký. So sánh với yêu cầu C.7:
-- khung nhìn công khai cần có cả N04 với sĩ số 0.
SELECT * FROM qldiem.v_quy_mo_thu ORDER BY ma_lhp;
CREATE OR REPLACE VIEW qldiem.v_quy_mo_thu AS
SELECT l.ma_lhp, count(d.ma_sv) AS so_luot
FROM qldiem.lop_hp AS l
LEFT JOIN qldiem.dang_ky AS d ON d.ma_lhp = l.ma_lhp
GROUP BY l.ma_lhp;
SELECT * FROM qldiem.v_quy_mo_thu ORDER BY ma_lhp;

GRANT USAGE ON SCHEMA qldiem TO kgu_doc_thu;
GRANT SELECT ON qldiem.v_quy_mo_thu TO kgu_doc_thu;
SELECT has_table_privilege('kgu_doc_thu',
       'qldiem.v_quy_mo_thu', 'SELECT') AS duoc_doc;
REVOKE SELECT ON qldiem.v_quy_mo_thu FROM kgu_doc_thu;
SELECT has_table_privilege('kgu_doc_thu',
       'qldiem.v_quy_mo_thu', 'SELECT') AS duoc_doc;
ROLLBACK;
