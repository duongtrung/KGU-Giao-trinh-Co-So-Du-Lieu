# Bài C.7 · Phân quyền và hai giao dịch công bố điểm

Dùng [dữ liệu quản lý điểm](../../../../du-lieu/01-quan-ly-diem.sql) trong CSDL thực hành. Hai cán bộ cùng muốn công bố điểm cho lượt đăng ký SV02/N01. Cả hai chọn điều kiện `diem IS NULL` để chỉ cập nhật một lượt đang chờ điểm. Thí nghiệm cho thấy máy chủ xử lý điều kiện đó thế nào khi hai người cùng sửa một dòng.

## 1. Quyền đọc bảng và khung nhìn

[01-quyen-doc-cot-va-khung-nhin.sql](01-quyen-doc-cot-va-khung-nhin.sql) chạy bằng tài khoản có quyền tạo vai trò và là chủ sở hữu các đối tượng liên quan. Tệp minh họa quyền đọc một số cột, sau đó tạo khung nhìn sĩ số. Quan sát sự khác biệt giữa báo cáo chỉ gồm các lớp đã có đăng ký và báo cáo dùng LEFT JOIN có đủ N01, N02, N03, N04. Hàm kiểm tra quyền trên khung nhìn trả về `t` sau GRANT và `f` sau REVOKE. Vai trò thử và khung nhìn được hoàn tác khi giao dịch kết thúc.

## 2. Hai phiên cùng sửa SV02/N01

Trước khi bắt đầu, kiểm tra trạng thái bằng một kết nối bất kỳ.

```sql
SELECT ma_sv, ma_lhp, diem, diem IS NULL AS dang_cho
FROM qldiem.dang_ky
WHERE ma_sv = 'SV02' AND ma_lhp = 'N01';
```

Cần thấy một dòng, với `dang_cho = t`. Mở hai terminal ở thư mục gốc của kho, cùng kết nối vào một CSDL. Các lệnh bên dưới dùng máy chủ tại 127.0.0.1, cổng mặc định 5432. Trong Docker, dùng `docker compose exec db psql -X -U kgu -d kgu_sql` thay cho `psql -X -h 127.0.0.1 -U kgu -d kgu_sql`.

**Terminal A.** Chạy [phiên A](02-phien-a-cong-bo-diem.sql). Sau khi UPDATE 1 và điểm 7,5 hiện ra, giữ nguyên cửa sổ tại lời nhắc.

```sh
psql -X -h 127.0.0.1 -U kgu -d kgu_sql -v ON_ERROR_STOP=1 -f phu-luc/c-phong-thuc-hanh/c.2-loi-giai/c.7-phan-quyen-va-dong-thoi/02-phien-a-cong-bo-diem.sql
```

**Terminal B.** Chạy [phiên B](03-phien-b-cap-nhat-co-dieu-kien.sql). Sau dòng BEGIN, máy chủ chờ vì A đang giữ khóa trên dòng cần sửa.

```sh
psql -X -h 127.0.0.1 -U kgu -d kgu_sql -v ON_ERROR_STOP=1 -f phu-luc/c-phong-thuc-hanh/c.2-loi-giai/c.7-phan-quyen-va-dong-thoi/03-phien-b-cap-nhat-co-dieu-kien.sql
```

**Quay lại A và nhấn Enter.** Với mặc định, A thực hiện COMMIT. B tiếp tục và kiểm tra điều kiện trên dòng mới nhất, khi đó điểm đã là 7,5. B trả UPDATE 0 và truy vấn cuối thấy 7,5.

## 3. Thử A hủy thay đổi

Cả hai terminal phải hoàn tất lượt trước. Chạy [04-khoi-phuc-du-lieu-thu.sql](04-khoi-phuc-du-lieu-thu.sql) trong CSDL thử để đặt lại đúng điểm 7,5 vừa công bố về NULL. Chạy lại A với tùy chọn `-v huy=on` trước `-f`. Chạy B như cũ. Khi B đang chờ, nhấn Enter ở A.

| Phiên A | Khi B tiếp tục | Dữ liệu sau khi B hoàn tác |
|---|---|---|
| COMMIT | B tìm thấy điểm 7,5. Điều kiện chưa có điểm sai. UPDATE 0. | Điểm 7,5 đã được A công bố. |
| ROLLBACK | Điểm quay lại NULL. B ghi thử điểm 8,0, lệnh trả UPDATE 1. | Điểm trở lại NULL vì B kết thúc bằng ROLLBACK. |

Khi dùng pgAdmin, mở hai **kết nối riêng** trong Query Tool. Chạy BEGIN và UPDATE ở A, sau đó BEGIN và UPDATE ở B. Quay lại A để chạy COMMIT hoặc ROLLBACK. Ở B, chạy tiếp ROLLBACK và SELECT. Các dòng `\prompt` và `\if` thuộc chương trình psql.
