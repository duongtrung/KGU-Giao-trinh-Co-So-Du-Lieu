# Phụ lục thực hành

Phụ lục A triển khai bài tổng hợp quản lý điểm. Phụ lục C dùng bốn lược đồ nhỏ để thử từng câu truy vấn và đối chiếu kết quả. Trước tiên hãy [nạp bốn bộ dữ liệu dùng chung](../du-lieu/README.md). Các đường dẫn lệnh chạy từ thư mục gốc của kho, qua `psql` hoặc terminal của container.

## Phụ lục A · Bài thực hành tổng hợp quản lý điểm

| Mục trong sách | Thao tác | Kết quả cần quan sát |
|---|---|---|
| A.1 · Đề bài và dữ liệu nghiệm thu | [Dữ liệu quản lý điểm](../du-lieu/01-quan-ly-diem.sql) | Dùng mã để phân biệt SV01 với SV03 dù trùng họ tên. SV04 chưa có đăng ký, lớp N04 chưa có sinh viên. |
| A.2 · Sáu bước thực hiện và sản phẩm cần nộp | [Kiểm thử dữ liệu và ràng buộc](a-thuc-hanh-tong-hop/a.2-cai-dat-va-kiem-thu/01-kiem-thu-du-lieu-va-rang-buoc.sql) | Thử khóa ghép, khóa ngoại, miền điểm và cập nhật lan truyền. Mỗi ca vi phạm kỳ vọng được bắt tại chỗ. Tệp kết thúc bằng ROLLBACK. |
| A.3 · Lời giải tham chiếu và kết quả đối chiếu | [Báo cáo sĩ số và điểm](a-thuc-hanh-tong-hop/a.3-doi-chieu/01-bao-cao-si-so-va-diem.sql) | Theo thứ tự đăng ký, đã có điểm, đang chờ, N01 trả về (3, 2, 1) và N04 trả (0, 0, 0). |
| A.4 · Từ điển và sơ đồ đối chiếu khi cài đặt | [Đọc cột và khóa từ danh mục PostgreSQL](a-thuc-hanh-tong-hop/a.4-tu-dien/01-doi-chieu-cot-va-khoa.sql) | Đối chiếu điều kiện NULL, miền và từng thành phần khóa với Bảng A.3 và Hình A.2. |

## Phụ lục B · Tra cứu theo chương

Lời giải khái niệm và chứng minh nằm trong sách. Các bài có thể kiểm tra bằng dữ liệu được đặt cạnh chương tương ứng.

| Mục | Đường dẫn |
|---|---|
| B.1 và B.2 · Khái niệm, mô hình thực thể – kết hợp | [Chương 1](../chuong-01-tong-quan/README.md) · [Chương 2](../chuong-02-mo-hinh-er/README.md) |
| B.3 và B.4 · Đại số quan hệ và SQL | [Chương 3](../chuong-03-mo-hinh-quan-he/README.md) · [Chương 4](../chuong-04-sql/README.md) |
| B.5 và B.6 · Chuẩn hóa và tìm kiếm theo vectơ | [Chương 5](../chuong-05-chuan-hoa/README.md) · [Chương 6](../chuong-06-co-so-du-lieu-vecto/README.md) |

## Phụ lục C.1 · Chuẩn bị dữ liệu và dự đoán kết quả

Năm tệp sau là các ví dụ luyện thêm. Có thể chạy riêng từng tệp sau khi nạp bốn lược đồ. Trước mỗi SELECT, hãy ghi trước số dòng hoặc mã dự đoán, sau đó so với kết quả do máy chủ trả về.

| Nội dung | Ví dụ để tự kiểm tra |
|---|---|
| [Kết nối, DDL và giao dịch](c-phong-thuc-hanh/c.1-chuan-bi-du-lieu/luyen-them/01-ket-noi-ddl-va-giao-dich.sql) | Tạo bảng phúc khảo thử. So sánh trạng thái ngay trước và sau khi quay về SAVEPOINT. |
| [Toán tử, NULL và điểm](c-phong-thuc-hanh/c.1-chuan-bi-du-lieu/luyen-them/02-toan-tu-null-va-diem.sql) | So sánh 7/2 và 7.0/2. Dùng CASE để hiện điểm chờ. |
| [Phép nối và gom nhóm](c-phong-thuc-hanh/c.1-chuan-bi-du-lieu/luyen-them/03-phep-noi-va-gom-nhom.sql) | Nối ngạch và bậc, giữ lớp rỗng, tính trung bình có trọng số. |
| [Truy vấn lồng và phép tập hợp](c-phong-thuc-hanh/c.1-chuan-bi-du-lieu/luyen-them/04-truy-van-long-va-phep-tap-hop.sql) | Đối chiếu NOT EXISTS, INTERSECT và EXCEPT với các mã sinh viên dự đoán. |
| [Đệ quy, khung nhìn và chỉ mục](c-phong-thuc-hanh/c.1-chuan-bi-du-lieu/luyen-them/05-de-quy-khung-nhin-chi-muc.sql) | Lần theo học phần tiên quyết. Quan sát kế hoạch EXPLAIN trước khi kết thúc giao dịch thử. |

## Phụ lục C.2 · Lời giải và cách kiểm tra

| Bài | Tệp chạy được | Mốc kết quả trên dữ liệu ban đầu |
|---|---|---|
| C.1 | [Đếm lượt và tính trung bình](c-phong-thuc-hanh/c.2-loi-giai/c.1-dem-va-trung-binh.sql) | 6 lượt đăng ký, 5 điểm đã biết, trung bình 6,8. |
| C.2 | [Tìm sinh viên chưa có điểm](c-phong-thuc-hanh/c.2-loi-giai/c.2-chua-co-diem.sql) | SV04. Thêm một đăng ký có điểm NULL cho SV04 trong một giao dịch thử. Dự đoán lại rồi ROLLBACK. |
| C.3 | [Truy vấn nhân sự và ngạch bậc](c-phong-thuc-hanh/c.2-loi-giai/c.3-nhan-su-va-ngach-bac.sql) | Các mã trưởng khoa 107, 108. Mã cán bộ 1220 có hệ số 5,20. |
| C.4 | [Doanh thu theo giá bán](c-phong-thuc-hanh/c.2-loi-giai/c.4-hoa-don-theo-gia-ban.sql) | HD01 bằng 150.000 đồng, HD02 bằng 165.000 đồng. H03 chưa được bán. |
| C.5 | [Công bố điểm muộn](c-phong-thuc-hanh/c.2-loi-giai/c.5-cong-bo-diem.sql) | Cập nhật có điều kiện đầu tiên trả một dòng. Lặp lại trả 0 dòng. ROLLBACK khôi phục trạng thái ban đầu. |
| C.6 | [So sánh điểm gần nhất và cao nhất](c-phong-thuc-hanh/c.2-loi-giai/c.6-diem-gan-nhat-va-cao-nhat.sql) | Lượt học lại thử giúp thấy hai tiêu chí khác nhau. Với SV03/TH101, điểm gần nhất là 3, cao nhất là 6. |
| C.7 | [Phân quyền và xử lý hai phiên](c-phong-thuc-hanh/c.2-loi-giai/c.7-phan-quyen-va-dong-thoi/README.md) | Khung nhìn sĩ số có đủ bốn lớp. Ở mức Read Committed, kết quả phiên B phụ thuộc vào việc phiên A xác nhận hay hủy. |
