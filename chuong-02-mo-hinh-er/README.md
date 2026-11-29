# Chương 2. Mô hình thực thể – kết hợp

Hai bài SQL bổ sung giúp kiểm tra quyết định thiết kế sau khi vẽ mô hình ER. Dự đoán một khóa ứng viên hoặc một hành vi xóa, sau đó đối chiếu với PostgreSQL.

## Chạy bài

Mỗi tệp tự tạo dữ liệu trong phiên làm việc. Có thể chạy riêng từng tệp bằng psql hoặc mở cả tệp trong Query Tool của pgAdmin.

Ví dụ từ thư mục gốc của kho mã, sau khi khởi động PostgreSQL theo README chính:

```bash
docker compose exec db psql -X -v ON_ERROR_STOP=1 -U kgu -d kgu_sql -f chuong-02-mo-hinh-er/2.3-quy-tac-nghiep-vu/2.3.2-to-hop-thuoc-tinh/01-vi-du-2-16-khoa-ghep-dang-ky.sql
```

## Đối chiếu với giáo trình

| Mục | Tệp SQL | Dữ liệu | Kết quả để tự kiểm tra |
|---|---|---|---|
| 2.3.2 · VD 2.16 | [Dịch quy tắc của một đợt xét điểm thành khóa ghép](2.3-quy-tac-nghiep-vu/2.3.2-to-hop-thuoc-tinh/01-vi-du-2-16-khoa-ghep-dang-ky.sql) | — | SV01 có hai điểm khác nhau và CSDL có hai điểm khác nhau. Một cặp sinh viên–môn học chỉ xuất hiện một lần. |
| 2.5 · Thực thể yếu | [Chuyển quan hệ giữa NHA và PHONG thành khóa chính ghép và khóa ngoại](2.5-chuyen-mo-hinh/01-thuc-the-yeu-nha-va-phong.sql) | — | Hai phòng cùng số 101 ở hai nhà khác nhau có sức chứa 4 và 6. Sau phép thử xóa vẫn còn hai nhà. |
