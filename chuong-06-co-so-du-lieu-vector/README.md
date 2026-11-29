# Chương 6 · Cơ sở dữ liệu vectơ và tìm kiếm tương đồng

Chương này có ba bộ dữ liệu độc lập. Bốn học liệu ba chiều minh họa Ví dụ 6.1–6.2. Năm đoạn A–E dùng để tính tay các độ đo và kiểm tra bộ lọc. Thí nghiệm TH6.3 tự tạo 2.000 vectơ và ba truy vấn để so sánh tìm kiếm chính xác với hai kiểu chỉ mục gần đúng.

## Bắt đầu

Dùng PostgreSQL 17 và pgvector 0.8.0 để tái lập môi trường của giáo trình. Trước tiên, kiểm tra ngay trong CSDL thực hành.

```sql
SELECT name, default_version, installed_version
FROM pg_available_extensions
WHERE name = 'vector';
```

Nếu truy vấn trả về một dòng và `installed_version` còn trống, nhờ người quản trị chạy `CREATE EXTENSION vector;` trong **chính CSDL dùng để thực hành**. Nếu không có dòng nào, người quản trị cần cài các tệp pgvector tương thích với phiên bản PostgreSQL trên máy chủ. Vai trò dùng để nạp bộ A–E cần quyền tạo lược đồ trong CSDL. Ví dụ 6.1 và TH6.3 dùng bảng tạm. [Hướng dẫn cài pgvector](https://github.com/pgvector/pgvector#installation)

Sau khi thiết lập các biến kết nối theo README ở gốc kho, mở terminal tại **thư mục Chương 6** và chạy Ví dụ 6.1–6.2.

```sh
psql -X -v ON_ERROR_STOP=1 -f 6.2-truy-van/chay-vi-du-6-1-va-6-2.sql
```

Hai ví dụ dùng chung bảng tạm, nên tệp trên đọc hai phần bằng cùng một kết nối và hoàn tác ở cuối. Với pgAdmin, mở Query Tool trong CSDL thực hành, chạy toàn bộ tệp của mục 6.2.1 rồi chạy tệp Ví dụ 6.2 ở mục 6.2.2 trong **cùng tab**. Các lệnh bắt đầu bằng dấu gạch chéo ngược trong tệp ghép là lệnh riêng của psql.

## Đối chiếu với các mục và bài tập

| Mục trong giáo trình | Tệp SQL | Kết quả để đối chiếu |
|---|---|---|
| 6.1.1 · Dữ liệu của TH6.2 | [Nạp năm đoạn A–E](6.1-khong-gian-vecto/6.1.1-do-do/01-nap-nam-doan-hoc-lieu.sql) | Tạo `hoclieu.doan` gồm năm hàng. Có thể chạy lại trên đúng bộ mẫu. Nếu gặp dữ liệu ngoài mẫu, giao dịch báo lỗi và hoàn tác. |
| 6.1.1 · Ý nghĩa độ đo | [Đối chiếu ba cách xếp hạng](6.1-khong-gian-vecto/6.1.1-do-do/02-doi-chieu-ba-cach-xep-hang.sql) | Sau khi nạp A–E, so sánh khoảng cách cosin, khoảng cách Euclid và tích vô hướng. A và E cùng hướng nhưng có tích vô hướng khác nhau. |
| 6.2.1 · Ví dụ 6.1, TH6.1 | [Truy vấn một hoặc nhiều vectơ](6.2-truy-van/6.2.1-tim-kiem-vecto/01-vi-du-6-1-truy-van-don-va-nhieu-vecto.sql) | Q1 trả các mã 1, 2, 3. Q2 trả 3, 2, 1 khi dùng mã tăng dần để phá đồng hạng. |
| 6.2.2 · Ví dụ 6.2, TH6.1 | [Lọc chủ đề và tra khóa chính](6.2-truy-van/6.2.2-loc-thuoc-tinh/01-vi-du-6-2-loc-va-tra-khoa.sql) | Chỉ có hai hàng mang chủ đề `csdl`. Sau khi lọc, `LIMIT 3` trả hai hàng. |
| 6.2.2 · TH6.2 | [Lọc phạm vi và hiệu lực](6.2-truy-van/6.2.2-loc-thuoc-tinh/02-th6-2-loc-pham-vi-va-hieu-luc.sql) | Trên bộ A–E, hai đoạn công khai còn hiệu lực gần nhất là A và B, khoảng cách cosin lần lượt bằng 0 và xấp xỉ 0,04. |
| 6.2.3 · Tìm kiếm kết hợp | [Hợp nhất thứ hạng bằng RRF](6.2-truy-van/6.2.3-tim-kiem-ket-hop/01-hop-nhat-thu-hang-rrf.sql) | Hai danh sách có sẵn được hợp nhất thành B, A, D, C. Tệp này có thể chạy độc lập bằng SQL chuẩn của PostgreSQL. |
| 6.2.4 · Kế hoạch trên tập nhỏ | [Xem kế hoạch HNSW](6.2-truy-van/6.2.4-danh-gia/01-ke-hoach-hnsw-nam-doan.sql) | Nạp A–E trước. Đọc nút quét thực tế và giải thích lựa chọn của bộ lập kế hoạch trên năm hàng. |
| 6.2.4 · TH6.3 | [So sánh HNSW, IVFFlat và tìm chính xác](6.2-truy-van/6.2.4-danh-gia/02-th6-3-do-recall-hnsw-va-ivfflat.sql) | Mười hai dòng recall@5 tương ứng với bốn cấu hình gần đúng và ba truy vấn. Bảng cuối ghi loại quét cho cả chuẩn chính xác lẫn bốn cấu hình. |
| Cuối chương · TH6.2 | [Kiểm tra kết quả A–E](6.2-truy-van/6.2.4-danh-gia/03-th6-2-kiem-tra-ket-qua.sql) | Nạp A–E trước. Các khẳng định kiểm tra thứ hạng, phép tính trên B và ràng buộc loại vectơ không. |

Mục 6.1.2–6.1.3 giải thích dữ liệu và cơ sở dữ liệu vectơ. Mục 6.3 trình bày các tình huống ứng dụng, mục 6.4 giới thiệu công cụ và mục 6.5 nêu câu hỏi mở. Có thể dùng kết quả TH6.1–TH6.3 để thảo luận các mục này.

## Đọc kết quả TH6.3

Giữ năm mã gần nhất theo tìm kiếm chính xác làm tập chuẩn cho từng truy vấn. Với mỗi cấu hình, chia số mã chung giữa hai tập cho số mã chuẩn để có recall@5. Ghép bảng recall với bảng kế hoạch theo cùng cặp `cau_hinh` và `cau_hoi`. So sánh các cấu hình trên cùng truy vấn trước rồi mới tổng hợp. Chỉ mục, bộ nhớ đệm và phiên bản máy chủ đều có thể ảnh hưởng kết quả đo thời gian.

TH6.3 chạy được ngay khi phần mở rộng đã kích hoạt. Toàn bộ dữ liệu thí nghiệm và các chỉ mục phục vụ phép so sánh nằm trong giao dịch được hoàn tác ở cuối. Tham khảo cách đọc nút quét và thống kê bộ đệm trong [tài liệu EXPLAIN của PostgreSQL 17](https://www.postgresql.org/docs/17/using-explain.html).
