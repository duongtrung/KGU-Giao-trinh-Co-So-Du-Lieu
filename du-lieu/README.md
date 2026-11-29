# Bốn bộ dữ liệu dùng chung

Mỗi tệp tạo một lược đồ PostgreSQL trong một giao dịch. Chọn cơ sở dữ liệu UTF8 dành cho thực hành và nạp mỗi lược đồ một lần. Nếu lược đồ đã tồn tại, hãy kiểm tra bằng câu SELECT bên dưới trước khi nạp lại. Tình huống, ngày tháng, tên và hệ số trong các bảng là dữ liệu mô phỏng dùng để học.

| Tệp | Các bảng chính | Dấu hiệu nạp đúng | Dùng ở đâu |
|---|---|---|---|
| [01-quan-ly-diem.sql](01-quan-ly-diem.sql) | `qldiem.sinh_vien`, `lop`, `hoc_phan`, `lop_hp`, `dang_ky` | 4 sinh viên, 4 lớp học phần, 6 lượt đăng ký, 5 điểm đã biết | Phụ lục A, C.1, C.2 và C.5–C.7 |
| [02-nhan-su.sql](02-nhan-su.sql) | `nhansu.phong`, `chuc_vu`, `cbgv` | 10 cán bộ giảng viên trong danh sách, phòng 12 chưa có người | Bài C.3, phép chọn, nối ngoài, gom nhóm |
| [03-can-bo-vien-chuc.sql](03-can-bo-vien-chuc.sql) | `cbvc.don_vi`, `loai_dv`, `can_bo`, `ngach`, `bac_ngach` | 12 cán bộ, 5 đơn vị. Mã ngạch và bậc cùng tạo khóa tra hệ số | Bài C.3 và bài luyện phép nối |
| [04-ban-hang.sql](04-ban-hang.sql) | `banhang.hang`, `hoa_don`, `dong_hd` | 3 mặt hàng, 2 hóa đơn, 3 dòng hóa đơn | Bài C.4, thống kê doanh thu theo năm |

## Nạp và đọc kết quả

Chạy từ thư mục gốc của kho mã. Ví dụ dưới đây dùng tài khoản và tên CSDL trong cấu hình Docker của kho. Với máy chủ do giảng viên cung cấp, thay các thông số kết nối bằng thông số được cấp.

```sh
psql -X -h 127.0.0.1 -U kgu -d kgu_sql -v ON_ERROR_STOP=1 -f du-lieu/01-quan-ly-diem.sql -f du-lieu/02-nhan-su.sql -f du-lieu/03-can-bo-vien-chuc.sql -f du-lieu/04-ban-hang.sql
```

Nếu chạy bên trong container, dùng `docker compose exec db psql -X -U kgu -d kgu_sql` thay cho `psql -X -h 127.0.0.1 -U kgu -d kgu_sql`. Các đường dẫn tương đối vẫn xuất phát từ gốc kho mã.

```sql
SELECT count(*) AS so_luot_dang_ky,
       count(diem) AS so_luot_co_diem,
       avg(diem) AS diem_trung_binh
FROM qldiem.dang_ky;
```

Kết quả lần lượt là 6, 5 và 6,8. Trong thực hành, sinh viên nên giữ mã sinh viên khi gom nhóm vì SV01 và SV03 có cùng họ tên. Dữ liệu quản lý điểm của **Chương 4 chính văn** dùng một lược đồ riêng với khóa và tên thuộc tính khác. Xem [Chương 4](../chuong-04-sql/README.md) để chọn đúng bộ dữ liệu.

Các bước đối chiếu dữ liệu, thử khóa ngoại và nghiệm thu báo cáo được trình bày ở [Phụ lục A và C](../phu-luc/README.md).
