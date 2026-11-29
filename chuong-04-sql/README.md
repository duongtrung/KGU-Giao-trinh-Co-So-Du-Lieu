# Chương 4 · Ngôn ngữ truy vấn dữ liệu SQL

Bắt đầu bằng [hướng dẫn cài đặt PostgreSQL và Jupyter](00-nhap-mon-postgresql/README.md) rồi mở [notebook nhập môn có kết quả mẫu](00-nhap-mon-postgresql/00-huong-dan-postgresql.ipynb). Notebook dùng bảng tạm của riêng bài. Các ví dụ trong giáo trình dùng bộ dữ liệu cán bộ hoặc bộ dữ liệu quản lý điểm dưới đây.

## Chạy Ví dụ 4.1

Chạy hai lệnh sau từ thư mục gốc của kho khi PostgreSQL trong Docker Compose đã sẵn sàng. Lần đầu tạo lược đồ `sach4` trong một cơ sở dữ liệu thực hành trống. Tệp thứ hai dùng lại dữ liệu đó để đọc danh sách đơn vị. Khi dùng PostgreSQL cài trực tiếp, chạy phần lệnh bắt đầu từ `psql` và điều chỉnh tài khoản, tên cơ sở dữ liệu cho phù hợp.

```sh
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U kgu -d kgu_sql -f chuong-04-sql/4.1-gioi-thieu/don-vi-va-can-bo/01-du-lieu-sach4.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U kgu -d kgu_sql -f chuong-04-sql/4.2-cau-lenh-truy-van/4.2.1-xem-cac-cot/01-vi-du-04-01-den-04-03.sql
```

Kết quả đầu tiên có 5 đơn vị. Trong pgAdmin, mở lần lượt hai tệp bằng Query Tool và thực thi từng tệp trên cùng một cơ sở dữ liệu. Chỉ nạp mỗi bộ dữ liệu một lần, sau đó có thể chạy lại các ví dụ theo thứ tự tùy chọn.

## Chọn mục đang học

| Mục trong giáo trình | Ví dụ | Tệp thực hành |
|---|---|---|
| 4.1 · Giới thiệu | Kiểm tra kết nối và lược đồ | [Kiểm tra cơ sở dữ liệu](4.1-gioi-thieu/ket-noi/01-kiem-tra-co-so-du-lieu.sql) |
| 4.2 · Câu lệnh truy vấn | Cú pháp tổng quát | [Ký pháp SELECT](4.2-cau-lenh-truy-van/ky-phap-select.md) |
| 4.2.1 · Chọn cột, bí danh, biểu thức | 4.1–4.3 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.1-xem-cac-cot/01-vi-du-04-01-den-04-03.sql) |
| 4.2.2 · Chọn các dòng | 4.4–4.6 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.2-chon-cac-dong/01-vi-du-04-04-den-04-06.sql) |
| 4.2.3 · Sắp xếp kết quả | 4.7–4.8 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.3-sap-xep/01-vi-du-04-07-va-04-08.sql) |
| 4.2.4 · Gom nhóm và hàm kết tập | 4.9–4.11 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.4-gom-nhom/01-vi-du-04-09-den-04-11.sql) |
| 4.2.5 · Điều kiện trên nhóm | 4.12 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.5-dieu-kien-tren-nhom/01-vi-du-04-12.sql) |
| 4.2.6 · Truy vấn từ nhiều bảng | 4.13–4.14 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.6-truy-van-nhieu-bang/01-vi-du-04-13-va-04-14.sql) |
| 4.2.7 · Truy vấn lồng | 4.15–4.16 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.7-truy-van-long/01-vi-du-04-15-va-04-16.sql) |
| 4.2.8 · Kết nối ngoài, hợp, giao và hiệu | 4.17–4.20 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.8-ket-noi-va-tap-hop/01-vi-du-04-17-den-04-20.sql) |
| 4.2.9 · Biểu thức bảng chung | 4.21 | [Mở SQL](4.2-cau-lenh-truy-van/4.2.9-bieu-thuc-bang-chung/01-vi-du-04-21.sql) |
| 4.3 · Hàm và chuyển kiểu | Số học, ngày, chuỗi UTF8 | [Hàm số học](4.3-ham-so-chuoi-ngay/ham-so-hoc/01-ham-so-hoc-va-chuyen-kieu.sql) · [Ngày và chuỗi](4.3-ham-so-chuoi-ngay/ngay-va-chuoi/01-ngay-va-ma-hoa-utf8.sql) |

## Thực hành mở rộng

Nạp [lược đồ quản lý điểm](bai-tap-thuc-hanh/03-quan-ly-diem/01-du-lieu-diem-hoc-phan.sql) trước các bài sau.

- [Phúc khảo và giao dịch](thuc-hanh-mo-rong/phuc-khao/01-giao-dich-phuc-khao.sql) thực hiện CREATE, INSERT, UPDATE, SAVEPOINT, VIEW, INDEX và DELETE trong cùng một giao dịch. Lệnh ROLLBACK cuối bài hoàn tác các thay đổi.
- [Điều kiện “đăng ký tất cả học phần”](thuc-hanh-mo-rong/truy-van-tuong-quan/01-dang-ky-tat-ca-hoc-phan.sql) cho hai mã sinh viên thỏa điều kiện. So sánh với bài kiểm chứng khi yêu cầu có **điểm** ở tất cả học phần.
- [Quyền đọc báo cáo](thuc-hanh-mo-rong/phan-quyen/01-cap-thu-hoi-quyen-bao-cao.sql) dành cho tài khoản sở hữu lược đồ và có quyền CREATEROLE. Giá trị kiểm tra quyền đọc đổi từ true sang false trước khi giao dịch được hoàn tác.

## Bài tập cuối chương

| Bài | Nạp dữ liệu | Chạy và đối chiếu |
|---|---|---|
| Tự luận 1 · Công trình | [Công trình](bai-tap/01-cong-trinh/01-du-lieu-cong-trinh.sql) | [Ngày công, lương cao nhất](bai-tap/01-cong-trinh/02-ngay-cong-va-dong-hang.sql) |
| Tự luận 2 · Đặt hàng | [Đặt hàng](bai-tap/02-dat-hang/01-du-lieu-dat-hang.sql) | [Trị giá hóa đơn](bai-tap/02-dat-hang/02-tong-gia-tri-hoa-don.sql) |
| Thực hành 1 · Cán bộ giáo viên | [Cán bộ](4.1-gioi-thieu/don-vi-va-can-bo/01-du-lieu-sach4.sql) | [Kiểm tra dữ liệu đầu vào](bai-tap-thuc-hanh/01-can-bo-giao-vien/01-kiem-tra-ba-can-bo.sql) |
| Thực hành 2 · Cán bộ viên chức | [Cán bộ](4.1-gioi-thieu/don-vi-va-can-bo/01-du-lieu-sach4.sql) | [Đối chiếu khóa ghép và loại đơn vị](bai-tap-thuc-hanh/02-can-bo-vien-chuc/01-ghep-ngach-bac-va-loai-trong.sql) |
| Thực hành 3 · Quản lý điểm | [Quản lý điểm](bai-tap-thuc-hanh/03-quan-ly-diem/01-du-lieu-diem-hoc-phan.sql) | [Năm phép đối chiếu](bai-tap-thuc-hanh/03-quan-ly-diem/02-nam-phep-doi-chieu.sql) |

### Ba mươi nhiệm vụ của Bài thực hành 3

Thử dự đoán kết quả trước khi đọc câu SQL có cùng số. Mỗi tệp chạy độc lập sau khi nạp lược đồ quản lý điểm.

1. [Nhiệm vụ 1–10](bai-tap-thuc-hanh/03-quan-ly-diem/03-nhiem-vu-01-den-10.sql) kiểm tra trùng tên, ghép hồ sơ và phân biệt điều kiện “ít nhất một” với “mọi”.
2. [Nhiệm vụ 11–20](bai-tap-thuc-hanh/03-quan-ly-diem/04-nhiem-vu-11-den-20.sql) kiểm tra đồng hạng, điểm có trọng số, học lại và lớp rỗng.
3. [Nhiệm vụ 21–30](bai-tap-thuc-hanh/03-quan-ly-diem/05-nhiem-vu-21-den-30.sql) xếp hạng kết quả và lập báo cáo xét ngưỡng. Phân biệt đăng ký chưa có điểm với chưa đăng ký.

Trong dữ liệu mẫu, mã lớp B22TT4 có tên “Công nghệ thông tin khóa 11”. Cách viết “khóa” khớp giáo trình v6 để phép so sánh văn bản ở nhiệm vụ 3 trả đúng kết quả.
