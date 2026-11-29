# Chương 5. Phụ thuộc hàm và chuẩn hóa lược đồ quan hệ

Các bài SQL bổ sung dùng dữ liệu và phụ thuộc của giáo trình để kiểm tra lời giải bằng tay. Hai ví dụ cuối tách riêng hai câu hỏi: phép nối có sinh bộ giả hay không, và các phụ thuộc chiếu có đủ để kiểm tra mọi quy tắc ban đầu hay không.

## Chạy bài

Mỗi tệp tự tạo dữ liệu trong phiên làm việc. Có thể chạy riêng từng tệp bằng psql hoặc mở cả tệp trong Query Tool của pgAdmin.

Ví dụ từ thư mục gốc của kho mã, sau khi khởi động PostgreSQL theo README chính:

```bash
docker compose exec db psql -X -v ON_ERROR_STOP=1 -U kgu -d kgu_sql -f chuong-05-chuan-hoa/5.3-bao-dong/5.3.4-thuat-toan/01-qua-trinh-tinh-bao-dong-ab.sql
```

## Đối chiếu với giáo trình

| Mục | Tệp SQL | Dữ liệu | Kết quả để tự kiểm tra |
|---|---|---|---|
| 5.3.4.2 · Thuật toán tìm bao đóng | [Theo dõi tập thuộc tính được suy ra sau mỗi lượt](5.3-bao-dong/5.3.4-thuat-toan/01-qua-trinh-tinh-bao-dong-ab.sql) | — | Các lượt 0–4 in AB, ABC, ABCD, ABCDE, ABCDE. Lượt cuối xác nhận điểm cố định. |
| 5.5.3 và 5.6.6 · VD 5.23 | [Duyệt tập con, tính bao đóng, rồi loại các siêu khóa chưa tối tiểu](5.5-khoa/5.5.3-tim-tat-ca-khoa/01-vi-du-5-23-bay-khoa-ung-vien.sql) | — | Bảy khóa theo thứ tự AB, BC, BD, BE, CD, CE, CG. |
| 5.6.3 · Phép tách | [Chiếu xuống AB và BC, nối lại rồi lấy hiệu với dữ liệu ban đầu](5.6-dang-chuan-hoa/5.6.3-phep-tach/01-hai-bo-gia-khi-noi.sql) | — | Hai bộ giả là (1,x,q) và (2,x,p). |
| 5.6.8 · VD 5.31 | [Tìm cặp thí sinh–chuyên đề có hai người hướng dẫn sau phép tách BCNF](5.6-dang-chuan-hoa/5.6.8-boyce-codd/01-vi-du-5-31-mat-phu-thuoc.sql) | — | (T1,C1) xuất hiện với G1 và G2. Phép tách không mất thông tin nhưng không bảo toàn phụ thuộc (TS,CD) → GV. |

**Tự kiểm tra khóa BD.** Trong ví dụ 5.23, D cho E và G, BE cho C, rồi C cho A. Tập BD suy ra đủ sáu thuộc tính. Thử bỏ B hoặc D để kiểm tra tính tối tiểu trước khi đọc danh sách khóa do PostgreSQL tính.
