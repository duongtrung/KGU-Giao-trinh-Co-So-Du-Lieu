# Cơ sở dữ liệu · Thực hành PostgreSQL

Học liệu đi kèm **Giáo trình Cơ sở dữ liệu**, Trường Đại học Kiên Giang, học phần **G26180**, bản v5. Mỗi chương có bảng hướng dẫn tra theo mục, tiểu mục, số ví dụ hoặc bài tập của giáo trình. Dữ liệu mô phỏng và câu lệnh đều có trong kho.

**Tác giả giáo trình** · TS. Dương Trung Nghĩa (chủ biên), ThS. Châu Ngọc Nhung, ThS. Đào Thị Phấn và ThS. Võ Hoàng Nhân.

**Mới học PostgreSQL?** Bắt đầu bằng [notebook nhập môn của Chương 4](chuong-04-sql/00-nhap-mon-postgresql/00-huong-dan-postgresql.ipynb). Bạn có thể xem trước bảng kết quả và biểu đồ đã lưu, rồi chạy lại từng ô trên máy. Notebook tự tạo ba bảng tạm trong phiên kết nối và độc lập với các tệp nạp dữ liệu dưới đây. [Hướng dẫn cài đặt cho Windows, macOS và Linux](chuong-04-sql/00-nhap-mon-postgresql/README.md)

**Đang đọc giáo trình?** [Tra khối mã theo trang của giáo trình](DOI-CHIEU-GIAO-TRINH.md) hoặc [tìm vị trí mới của các tên tệp SQL trong bộ thực hành ban đầu](TRA-TEN-TEP.md).

## Tìm bài theo chương

| Chương | Thực hành |
|---|---|
| [1 · Tổng quan về cơ sở dữ liệu](chuong-01-tong-quan/README.md) | Tạo bảng học phần, ghi và đọc dữ liệu, cấp quyền và hoàn tác thay đổi. |
| [2 · Mô hình thực thể – kết hợp](chuong-02-mo-hinh-er/README.md) | Từ quy tắc nghiệp vụ đến khóa ghép và quan hệ tham chiếu. |
| [3 · Mô hình quan hệ và đại số quan hệ](chuong-03-mo-hinh-quan-he/README.md) | Đối chiếu phép chiếu, nối, hợp, giao, hiệu và câu hỏi “với mọi” bằng SQL. |
| [4 · Ngôn ngữ truy vấn dữ liệu SQL](chuong-04-sql/README.md) | Notebook nhập môn, Ví dụ 4.1–4.21 và ba nhóm bài thực hành, gồm 30 nhiệm vụ quản lý điểm. |
| [5 · Phụ thuộc hàm và chuẩn hóa](chuong-05-chuan-hoa/README.md) | Tìm phản ví dụ, tính bao đóng và khóa, kiểm tra phân rã. |
| [6 · Cơ sở dữ liệu vectơ](chuong-06-co-so-du-lieu-vecto/README.md) | Độ đo, lọc theo thuộc tính, hợp nhất thứ hạng, đánh giá tìm kiếm gần đúng bằng pgvector. |
| [Phụ lục A và C](phu-luc/README.md) | Thực hành tổng hợp, lời giải và giao dịch đồng thời trong hai cửa sổ psql. |

Chẳng hạn, để học `HAVING`, mở Chương 4, chọn mục **4.2.5**, đọc câu hỏi trước rồi chạy Ví dụ 4.12. Khi kết quả khác dự đoán, đối chiếu kết quả gom nhóm ở mục 4.2.4 để thấy điều kiện nào loại một nhóm. [Ví dụ 4.12](chuong-04-sql/4.2-cau-lenh-truy-van/4.2.5-dieu-kien-tren-nhom/01-vi-du-04-12.sql)

## Chạy các tệp SQL

Dùng một cơ sở dữ liệu UTF-8 riêng cho học phần. Các lệnh terminal dưới đây được chạy từ thư mục chứa README này, sau khi đã cài PostgreSQL hoặc khởi động dịch vụ Docker theo hướng dẫn. Mặc định tài khoản và cơ sở dữ liệu của bài là `kgu` và `kgu_sql`. Người dùng máy chủ của trường thay thông tin kết nối bằng tài khoản được cấp.

**Cài PostgreSQL trực tiếp**, dùng hai lệnh sau để nạp dữ liệu rồi chạy các ví dụ cơ sở.

```bash
psql -X -h 127.0.0.1 -U kgu -d kgu_sql -f chay/00-nap-du-lieu.sql
psql -X -h 127.0.0.1 -U kgu -d kgu_sql -f chay/01-vi-du-va-bai-tap.sql
```

**Dùng Docker Compose**, chạy cùng hai tệp bằng chương trình psql trong dịch vụ `db`.

```bash
docker compose exec -T db psql -X -U kgu -d kgu_sql -f chay/00-nap-du-lieu.sql
docker compose exec -T db psql -X -U kgu -d kgu_sql -f chay/01-vi-du-va-bai-tap.sql
```

Tệp nạp dữ liệu chuẩn bị tám lược đồ. Khi chạy lần hai, tệp kiểm tra tên các bảng và giữ dữ liệu đang có trong lược đồ đã nạp. Nếu trùng tên với lược đồ thiếu bảng mẫu, chương trình báo lỗi. Để tái lập toàn bộ dữ liệu ban đầu, hãy dùng một cơ sở dữ liệu thực hành mới. Các kết quả đối chiếu trong lời giải dùng bộ dữ liệu ban đầu. [Mô tả bốn bộ dữ liệu dùng chung](du-lieu/README.md)

Sau khi nạp, bạn có thể thay đường dẫn sau `-f` bằng tệp SQL của bài muốn làm. Các tệp điều phối dùng lệnh `\ir` của psql để tìm tệp con theo vị trí tương đối. Bảng dưới cho biết nên dùng tệp nào.

| Muốn chạy | Điều kiện | Tệp |
|---|---|---|
| Ví dụ và bài tập Chương 1–5, Phụ lục A và C | Đã nạp dữ liệu mẫu. | [Chạy phần cơ sở](chay/01-vi-du-va-bai-tap.sql) |
| Ví dụ vectơ, chỉ mục HNSW/IVFFlat và đo recall | Máy chủ đã cài pgvector. Người chạy có quyền dùng tiện ích và có thể cần quản trị viên kích hoạt lần đầu. | [Chạy Chương 6](chay/02-thuc-hanh-vecto.sql) |
| Bài cấp và thu hồi quyền | Đã nạp dữ liệu. Tài khoản sở hữu đối tượng thực hành và được phép tạo vai trò. | [Chạy bài phân quyền](chay/03-thuc-hanh-phan-quyen.sql) |
| Quan sát hai giao dịch tranh chấp cùng một lượt đăng ký | Hai cửa sổ psql cùng nối vào một cơ sở dữ liệu thực hành. | [Hướng dẫn Phụ lục C, Bài C.7](phu-luc/README.md) |

Học liệu đã được chạy trên PostgreSQL 17.12 với pgvector 0.8.0 cho phần vectơ. Cấu hình Docker đi kèm chọn PostgreSQL 17 và pgvector 0.8.2. Bài nhập môn và các chương 1–5 chỉ cần PostgreSQL. [Cấu hình Docker](compose.yaml) · [Phụ thuộc của notebook](requirements-notebook.txt)

