-- Dùng lược đồ diem_hoc_phan. Thực hiện với chủ sở hữu và quyền tạo vai trò.
BEGIN;
CREATE ROLE sach4_doc_bao_cao NOLOGIN;
CREATE VIEW diem_hoc_phan.v_so_dang_ky AS
SELECT mahp,hocky,namhoc,count(*) AS so_dang_ky
FROM diem_hoc_phan.dangky GROUP BY mahp,hocky,namhoc;
GRANT USAGE ON SCHEMA diem_hoc_phan TO sach4_doc_bao_cao;
GRANT SELECT ON diem_hoc_phan.v_so_dang_ky TO sach4_doc_bao_cao;
SELECT has_table_privilege('sach4_doc_bao_cao','diem_hoc_phan.v_so_dang_ky','SELECT') AS doc_truoc_thu_hoi;
REVOKE SELECT ON diem_hoc_phan.v_so_dang_ky FROM sach4_doc_bao_cao;
SELECT has_table_privilege('sach4_doc_bao_cao','diem_hoc_phan.v_so_dang_ky','SELECT') AS doc_sau_thu_hoi;
ROLLBACK;
