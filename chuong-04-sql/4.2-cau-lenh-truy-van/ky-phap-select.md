# Ký pháp của câu lệnh SELECT

Các đoạn dưới đây chép ký pháp tổng quát trong giáo trình. Dấu ngoặc vuông biểu thị phần tùy chọn. Dấu ba chấm và tên đặt trong dấu ngoặc nhọn là vị trí cần thay thế. Mở tệp SQL của tiểu mục tương ứng để chạy một truy vấn hoàn chỉnh.

## Câu lệnh tổng quát ở mục 4.2

```text
SELECT [DISTINCT] <danh_sách_cột | biểu_thức>
FROM <bảng_1> [ {INNER | LEFT [OUTER] | RIGHT [OUTER] | FULL [OUTER]} JOIN <bảng_2> ON
<điều_kiện_nối> ] ...
[WHERE <điều_kiện_lọc_hàng>]
[GROUP BY <cột_nhóm_1>, <cột_nhóm_2>, ...] [HAVING <điều_kiện_trên_nhóm>]
[ORDER BY <cột hoặc biểu thức> [ASC | DESC], ...] [LIMIT <số_dòng>] [OFFSET <số_dòng_bỏ_qua>];
```

## 4.2.1 · Chọn cột

```text
SELECT [DISTINCT] { * | <cột | biểu_thức | hàm_kết_tập> } [AS <bí_danh>]
[, <cột | biểu_thức | hàm_kết_tập> [AS <bí_danh>] ...]
FROM <tên_bảng>;
```

## 4.2.2 · Lọc hàng

```text
SELECT <danh_sách_cột> FROM <tên_bảng>
WHERE <biểu_thức_điều_kiện>;
```

## 4.2.3 · Sắp xếp

```text
ORDER BY <cột | biểu_thức> [ASC|DESC], …
SELECT <danh_sách_cột> FROM <tên_bảng>
[WHERE <biểu_thức_điều_kiện>]
[ORDER BY <cột | biểu_thức | thứ_tự_cột> [ASC | DESC], ...];
```

## 4.2.8 · Phép nối và UNION

```text
SELECT <danh_sách_cột> FROM <bảng_trái>
{INNER | LEFT [OUTER] | RIGHT [OUTER] | FULL [OUTER]}
JOIN <bảng_phải> ON <điều_kiện_nối>;
SELECT  Danh_sách_các_cột FROM  Tên_bảng
UNION
SELECT  Danh_sách_các_cột FROM Tên_bảng
[ORDER BY Danh_sách_cột_sắp_xếp]
```

## 4.2.9 · CTE

```text
WITH Tên_bảng_tạm AS ( SELECT ...
)
SELECT ... FROM Tên_bảng_tạm;
```
