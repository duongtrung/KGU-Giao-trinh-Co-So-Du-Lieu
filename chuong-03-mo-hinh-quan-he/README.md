# Chương 3. Mô hình quan hệ và đại số quan hệ

Các tệp minh họa dùng SQL để kiểm tra kết quả trên tập bộ. So sánh ba toán tử UNION, EXCEPT và INTERSECT trên cùng hai lớp trước khi chuyển sang câu hỏi “với mọi”.

## Chạy bài

Dùng cơ sở dữ liệu thực hành đã nạp [dữ liệu quản lý điểm](../du-lieu/01-quan-ly-diem.sql) và [dữ liệu nhân sự](../du-lieu/02-nhan-su.sql). Cột dữ liệu trong bảng chỉ ra tệp cần nạp một lần: 01 là quản lý điểm, 02 là nhân sự. Dấu “—” chỉ bài tự tạo dữ liệu trong phiên.

Ví dụ từ thư mục gốc của kho mã, sau khi khởi động PostgreSQL theo README chính:

```bash
docker compose exec db psql -X -v ON_ERROR_STOP=1 -U kgu -d kgu_sql -f chuong-03-mo-hinh-quan-he/3.4-cac-phep-toan/3.4.1-phep-chieu/01-chieu-ho-ten-loai-trung.sql
```

## Đối chiếu với giáo trình

| Mục | Tệp SQL | Dữ liệu | Kết quả để tự kiểm tra |
|---|---|---|---|
| 3.4.1 | [Loại dòng trùng khi chiếu họ tên](3.4-cac-phep-toan/3.4.1-phep-chieu/01-chieu-ho-ten-loai-trung.sql) | 01 | Bốn mã sinh viên cho ba họ tên. |
| 3.4.2 | [Chọn cán bộ theo chức vụ, phòng và hệ số; chọn sinh viên đạt ngưỡng điểm](3.4-cac-phep-toan/3.4.2-phep-chon/01-chon-can-bo-va-sinh-vien.sql) | 01, 02 | Danh sách cuối gồm SV01 và SV02. |
| 3.4.3 · VD 3.16 | [Tích Đề-các của hai quan hệ nhỏ](3.4-cac-phep-toan/3.4.3-tich-de-cac/01-vi-du-3-16-sau-bo.sql) | — | Kết quả có sáu hàng và sáu thuộc tính. |
| 3.4.4–3.4.5 | [Nối danh mục học phần, tự nối nhân viên và giữ lớp chưa có điểm](3.4-cac-phep-toan/3.4.4-phep-ket-noi/01-noi-danh-muc-va-noi-ngoai.sql) | 01 | N04 xuất hiện với mã sinh viên và điểm đều NULL. |
| 3.5.1 | [Hợp hai tập mã sinh viên có lược đồ tương thích](3.5-quan-he-tuong-thich/3.5.1-phep-hop/01-hop-hai-danh-sach.sql) | 01 | UNION cho ba mã SV01, SV02, SV03. UNION ALL cho năm dòng. |
| 3.5.2 | [EXCEPT tìm phần khác biệt giữa hai tập](3.5-quan-he-tuong-thich/3.5.2-phep-tru/01-sinh-vien-thuoc-hieu.sql) | 01 | N01 trừ N02 cho SV03. Tập sinh viên trừ tập đã đăng ký cho SV04. |
| 3.5.3 | [INTERSECT tìm người đăng ký cả hai lớp](3.5-quan-he-tuong-thich/3.5.3-phep-giao/01-sinh-vien-trong-ca-hai-lop.sql) | 01 | SV01 và SV02. |
| Sau 3.5.3 · Phép chia và câu hỏi “với mọi” | [Kiểm tra từng sinh viên có đăng ký đủ N01 và N02 bằng hai tầng NOT EXISTS](3.5-quan-he-tuong-thich/sau-3.5.3-phep-chia/01-phep-chia-voi-moi-lop.sql) | 01 | SV01 và SV02 đều có đủ lượt đăng ký, dù một điểm của SV02 còn NULL. |
| 3.6.1–3.6.2 | [So sánh COUNT(*), COUNT(cột), COUNT(DISTINCT ...), AVG và SUM theo nhóm](3.6-ham-ket-tap/3.6.2-ket-tap-theo-nhom/01-dem-tinh-tong-va-trung-binh.sql) | 01 | Ở lớp N04, số lượt và số điểm đều bằng 0 còn trung bình là NULL. |

**Tự kiểm tra phép chia.** Trong truy vấn “với mọi”, thay phần xác định tập bắt buộc bằng `SELECT ma_lhp FROM qldiem.lop_hp WHERE false`. Khi danh sách bắt buộc rỗng, cả bốn sinh viên đều đạt, kể cả SV04 chưa có đăng ký. Khôi phục N01 và N02 rồi thêm `AND d.diem >= 5` vào truy vấn trong cùng. Trong bộ dữ liệu này chỉ còn SV01.
