# Chương 1. Tổng quan về cơ sở dữ liệu

Chọn hai tệp đầu để thử từ định nghĩa bảng đến thêm và đọc dữ liệu. Mở tệp giao dịch để quan sát một thay đổi có thể được hoàn tác trong cùng phiên.

## Chạy bài

Dùng cơ sở dữ liệu thực hành đã nạp [dữ liệu quản lý điểm](../du-lieu/01-quan-ly-diem.sql). Cột dữ liệu trong bảng chỉ ra tệp cần nạp một lần: 01 là quản lý điểm, 02 là nhân sự. Dấu “—” chỉ bài tự tạo dữ liệu trong phiên.

Ví dụ từ thư mục gốc của kho mã, sau khi khởi động PostgreSQL theo README chính:

```bash
docker compose exec db psql -X -v ON_ERROR_STOP=1 -U kgu -d kgu_sql -f chuong-01-tong-quan/1.4-ngon-ngu-du-lieu/1.4.1-dinh-nghia-du-lieu/01-vi-du-1-09-va-1-10-tao-va-doc-hoc-phan.sql
```

## Đối chiếu với giáo trình

| Mục | Tệp SQL | Dữ liệu | Kết quả để tự kiểm tra |
|---|---|---|---|
| 1.4.1–1.4.2 · VD 1.9–1.10 | [Tạo bảng HOCPHAN, thêm một dòng và truy vấn bằng chính mã của giáo trình](1.4-ngon-ngu-du-lieu/1.4.1-dinh-nghia-du-lieu/01-vi-du-1-09-va-1-10-tao-va-doc-hoc-phan.sql) | — | Một dòng TH101, Cơ sở dữ liệu. ROLLBACK hoàn tác ví dụ. |
| 1.4.2 | [Tạo danh mục tạm hp_thu, thêm một học phần rồi lọc theo số tín chỉ](1.4-ngon-ngu-du-lieu/1.4.2-thao-tac-du-lieu/01-thuc-hanh-danh-muc-hoc-phan.sql) | — | Học phần TH101 có 3 tín chỉ. |
| 1.4.4 | [Đặt SAVEPOINT, đổi điểm rồi quay về mốc đã đặt](1.4-ngon-ngu-du-lieu/1.4.4-dieu-khien-giao-dich/01-diem-khoi-phuc-khi-sua-diem.sql) | 01 | Điểm của SV01 ở lớp N01 trở lại 8,0 (dữ liệu ban đầu). |
| 1.4.3 · Cấp và thu hồi quyền đọc | [Quyền đọc cột và khung nhìn](../phu-luc/c-phong-thuc-hanh/c.2-loi-giai/c.7-phan-quyen-va-dong-thoi/01-quyen-doc-cot-va-khung-nhin.sql) | 01 | Phần đầu tệp thực hiện GRANT và REVOKE đối với hai cột của qldiem.hoc_phan. Tài khoản thực hành cần quyền tạo vai trò và cấp quyền trên đối tượng. |

Mục 1.4.4 cũng có bài thực hành hai phiên ở [Phụ lục C.7](../phu-luc/c-phong-thuc-hanh/c.2-loi-giai/c.7-phan-quyen-va-dong-thoi). Hai phiên dùng cùng một cơ sở dữ liệu để quan sát khóa và kết quả UPDATE sau khi phiên thứ nhất hoàn tất.
