# Từ máy mới đến truy vấn PostgreSQL đầu tiên

Bạn sẽ mở một cơ sở dữ liệu trên máy cá nhân, kiểm tra kết nối bằng `psql`, rồi dùng Jupyter để xem tác động của từng câu SQL lên dữ liệu. Nếu muốn đọc bài trước khi cài đặt, hãy mở [notebook có sẵn kết quả và biểu đồ](00-huong-dan-postgresql.ipynb) ngay trên GitHub.

| Bạn đang ở đâu? | Bạn gõ gì ở đó? | Dấu hiệu nhận biết |
|---|---|---|
| Terminal trên máy tính | Lệnh khởi động PostgreSQL hoặc JupyterLab | PowerShell trên Windows, Terminal trên macOS/Linux |
| Trong chương trình `psql` | Câu SQL, hoặc lệnh riêng của `psql` như `\conninfo` | Lời nhắc chứa tên cơ sở dữ liệu, chẳng hạn `kgu_sql=>` hoặc `kgu_sql=#` |
| Trong notebook Jupyter | Chạy lần lượt các ô đã soạn bằng **Shift + Enter** | Có mã Python gửi câu SQL đến PostgreSQL và có kết quả dưới ô |

## 1. Chuẩn bị thư mục

Tải ZIP của kho mã, giải nén và mở terminal ở thư mục **chứa `compose.yaml` và `requirements-notebook.txt`**. Các lệnh terminal trong bài đều lấy thư mục đó làm điểm xuất phát. Để chạy notebook, cài Python 3.11, 3.12 hoặc 3.13 trên máy. [Python cho các hệ điều hành](https://www.python.org/downloads/)

Chọn **một** trong hai cách dưới đây để có máy chủ PostgreSQL. Sau khi chọn xong, cả hai cách đều học tiếp từ mục 3.

## 2A. Khởi động bằng Docker Compose

**Cách thuận tiện khi học cả sáu chương.** Cấu hình đi kèm tải PostgreSQL 17 và các tệp mở rộng pgvector 0.8.2 dùng ở Chương 6. Docker Desktop có sẵn Compose. Trên Linux có thể dùng Docker Engine cùng Compose plugin. Mở Docker, chờ dịch vụ hoạt động rồi gõ `docker compose version` trong terminal. [Cài đặt Docker Compose](https://docs.docker.com/compose/install/) · [Bản phát hành pgvector](https://github.com/pgvector/pgvector)

**Đặt mật khẩu do bạn chọn.** Trong thư mục có `compose.yaml`, tạo tệp văn bản tên đúng là `.env` (trên Windows chú ý phần mở rộng `.txt`). Thay nội dung giữa hai dấu nháy đơn dưới đây bằng mật khẩu riêng của bạn. Dùng chữ, số hoặc dấu gạch nối để dễ nhập trong bài thực hành. Tệp này chỉ dùng trên máy của bạn và đã nằm trong danh sách Git bỏ qua.

```dotenv
POSTGRES_PASSWORD='thay-bang-mat-khau-rieng-cua-ban'
```

Nếu muốn nhập mật khẩu ẩn ở terminal thay vì lưu vào tệp, dùng **một** trong hai khối sau, rồi giữ cùng cửa sổ cho các lệnh Docker. Trên macOS/Linux với Bash hoặc Zsh:

```bash
printf 'Mật khẩu PostgreSQL: '
IFS= read -r -s POSTGRES_PASSWORD
printf '\n'
export POSTGRES_PASSWORD
```

Trên Windows với PowerShell:

```powershell
$secret = Read-Host 'Mật khẩu PostgreSQL' -AsSecureString
$env:POSTGRES_PASSWORD = [System.Net.NetworkCredential]::new('', $secret).Password
Remove-Variable secret
```

**Khởi động và mở `psql`.** Gõ các lệnh sau ở terminal. Lệnh thứ nhất có thể mất vài phút ở lần tải đầu. Chờ cho đến khi `docker compose ps` báo `healthy`, sau đó mở phiên làm việc.

```console
docker compose up -d db
docker compose ps
docker compose exec db psql -U kgu -d kgu_sql
```

Máy chủ chỉ nghe trên địa chỉ cục bộ `127.0.0.1` của máy tính qua cổng công bố. Cấu hình mặc định dùng cổng **5432**, tài khoản **kgu**, cơ sở dữ liệu **kgu_sql**. Thư mục mã được gắn ở `/hoc-lieu` trong container để `psql` đọc trực tiếp các tệp SQL. Chuyển đến mục 3.

## 2B. Cài PostgreSQL trực tiếp

**Cách thuận tiện nếu chỉ học SQL ở Chương 4 hoặc máy đã có PostgreSQL 17.** Dùng bản cập nhật hiện có của nhánh 17. Chương 4 sử dụng các chức năng chuẩn có sẵn trong PostgreSQL.

| Hệ điều hành | Cài đặt và mở phiên quản trị ban đầu |
|---|---|
| Windows | Chọn trình cài PostgreSQL 17, giữ **PostgreSQL Server** và **Command Line Tools**, ghi lại mật khẩu tài khoản `postgres` và cổng. Mở **SQL Shell (psql)**, kết nối đến `localhost`, cơ sở dữ liệu `postgres`, tên người dùng `postgres`. [Trang cài đặt Windows](https://www.postgresql.org/download/windows/) |
| macOS | Chọn trình cài tương tác EDB cho PostgreSQL 17 theo kiến trúc máy. Sau khi cài, ở Terminal chạy `/Library/PostgreSQL/17/bin/psql -h localhost -U postgres -d postgres`. Nhập mật khẩu đã đặt trong trình cài. [Trang cài đặt macOS](https://www.postgresql.org/download/macosx/) |
| Ubuntu/Debian | Bật kho gói PostgreSQL chính thức theo bản phân phối, chạy `sudo apt install postgresql-17 postgresql-client-17`, rồi `sudo systemctl start postgresql`. Dùng `sudo -u postgres psql -d postgres` để mở phiên quản trị. [Ubuntu](https://www.postgresql.org/download/linux/ubuntu/) · [Debian](https://www.postgresql.org/download/linux/debian/) |
| Các bản Linux khác | Chọn bản phân phối để cài PostgreSQL 17 và trình khách `psql`, sau đó mở phiên quản trị theo hướng dẫn của gói. [Các bản phân phối Linux](https://www.postgresql.org/download/linux/) |

**Tạo tài khoản và cơ sở dữ liệu cho bài học.** Trong phiên `psql` quản trị, thực hiện một lần trên bản cài mới. Sau lệnh thứ hai, nhập mật khẩu riêng hai lần theo lời nhắc. Nếu nhà trường đã cấp tài khoản và cơ sở dữ liệu thực hành, dùng thông tin được cấp và chuyển sang mục 3.

```text
CREATE ROLE kgu LOGIN;
\password kgu
CREATE DATABASE kgu_sql OWNER kgu;
\q
```

Mở lại `psql` bằng **tài khoản sinh viên `kgu`** ở terminal:

```console
psql -h 127.0.0.1 -p 5432 -U kgu -d kgu_sql
```

Nếu tên lệnh `psql` chưa có trong `PATH`, trên Windows mở lại **SQL Shell** và nhập các giá trị ở dòng trên. Trên macOS dùng lại đường dẫn đầy đủ đến `psql` nêu trong bảng.

## 3. Kiểm tra bằng truy vấn đầu tiên

Ở lời nhắc `kgu_sql=>` hoặc `kgu_sql=#`, gõ từng dòng. Hai lệnh bắt đầu bằng dấu gạch chéo ngược là lệnh điều khiển `psql`. Các câu SQL có dấu chấm phẩy ở cuối.

```text
\conninfo
SHOW server_version;
SELECT current_database() AS co_so_du_lieu, current_user AS tai_khoan;
SELECT 6 * 7 AS ket_qua;
\q
```

Ở cấu hình đi kèm, hai cột của truy vấn thứ nhất cho kết quả `kgu_sql` và `kgu`. Truy vấn cuối trả về **42**. Sau `\q`, bạn trở lại terminal, còn máy chủ vẫn tiếp tục chạy. [Hướng dẫn psql của PostgreSQL 17](https://www.postgresql.org/docs/17/app-psql.html)

## 4. Mở JupyterLab và chạy notebook

Trong thư mục gốc của kho mã, tạo môi trường Python riêng. Chọn **một** khối lệnh theo hệ điều hành. Lệnh cuối sẽ mở JupyterLab và notebook trong trình duyệt.

**macOS/Linux**

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements-notebook.txt
.venv/bin/python -m jupyterlab chuong-04-sql/00-nhap-mon-postgresql/00-huong-dan-postgresql.ipynb
```

**Windows PowerShell**

```powershell
py -3 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements-notebook.txt
.\.venv\Scripts\python.exe -m jupyterlab chuong-04-sql/00-nhap-mon-postgresql/00-huong-dan-postgresql.ipynb
```

Nếu Windows chỉ nhận lệnh `python`, dùng `python -m venv .venv` ở dòng đầu. Nếu Ubuntu/Debian báo thiếu `ensurepip`, cài `sudo apt install python3-venv` và tạo lại môi trường. [Cài JupyterLab](https://jupyter.org/install)

Trong notebook, chọn kernel **Python 3 (ipykernel)**. Chạy từ đầu bằng **Shift + Enter** và nhập mật khẩu của tài khoản `kgu` khi được hỏi. Tệp `.env` trong mục 2A phục vụ Docker Compose. Dùng mật khẩu đã đặt ở đó khi notebook kết nối lần đầu. Hãy nhìn bảng kết quả trước khi chạy ô tiếp theo. Để chạy lại từ một phiên mới, chọn **Kernel → Restart Kernel and Run All Cells**. Các bảng tạm của bài này thuộc phiên kết nối của notebook.

## 5. Điều chỉnh khi cổng hoặc tài khoản khác mặc định

Nếu cổng 5432 đã có máy chủ khác sử dụng và bạn chọn Docker, thêm dòng `PGPORT_HOST=5433` vào `.env` rồi chạy lại `docker compose up -d db`. Bên trong container, PostgreSQL vẫn nghe ở cổng 5432. Khi kết nối từ Jupyter trên máy tính, đặt `PGPORT=5433` trong terminal **trước khi mở JupyterLab**.

| Biến notebook đọc | Giá trị mặc định | Khi nào thay đổi? |
|---|---|---|
| `PGHOST` | `127.0.0.1` | Máy chủ do trường cấp có địa chỉ khác |
| `PGPORT` | `5432` | Bạn dùng cổng 5433 hoặc cổng khác |
| `PGDATABASE` | `kgu_sql` | Tên cơ sở dữ liệu được cấp khác |
| `PGUSER` | `kgu` | Tên đăng nhập được cấp khác |

Ví dụ, trong Bash/Zsh dùng `export PGPORT=5433`. Trong PowerShell dùng `$env:PGPORT = '5433'`. Khi vừa đổi biến môi trường, khởi động lại JupyterLab từ cửa sổ terminal đó. Notebook cho phép nhập mật khẩu ẩn hoặc dùng `PGPASSWORD` đã được thiết lập sẵn trong môi trường.

| Thông báo | Kiểm tra |
|---|---|
| `connection refused` | Kiểm tra máy chủ đã chạy, cổng đúng và Docker báo `healthy`. |
| `password authentication failed` | Thử đăng nhập bằng cùng tài khoản, mật khẩu, cổng và tên cơ sở dữ liệu từ máy chủ chạy notebook. Khi dùng Docker trên máy cá nhân, thay đổi mật khẩu của tài khoản hiện có bằng `\password kgu` trong `psql`, rồi cập nhật `.env`. Biến khởi tạo của Docker chỉ có hiệu lực khi tạo vùng dữ liệu lần đầu. |
| `No module named psycopg2` | Đóng JupyterLab, chạy lại lệnh cài từ `requirements-notebook.txt` và mở lại bằng chương trình Python trong `.venv`. |
| Máy báo thiếu bảng tạm sau khi khởi động lại kernel | Chạy lại các ô từ đầu để tạo dữ liệu trong phiên kết nối mới. |

Khi học xong với Docker, gõ `docker compose stop db` ở terminal. Dữ liệu thường trú nằm trong volume `kgu_pg17` của dự án. Buổi sau dùng `docker compose up -d db` để tiếp tục.

[Quay về Chương 4](../README.md) · [Mở notebook](00-huong-dan-postgresql.ipynb) · [Mục lục toàn bộ kho mã](../../README.md)
