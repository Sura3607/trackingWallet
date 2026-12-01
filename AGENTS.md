# Hướng dẫn làm việc với trackingWallet

## Tổng quan

trackingWallet dùng mã nguồn ezBookkeeping để xây dựng ứng dụng quản lý tài chính cá nhân tự triển khai. Người dùng có thể ghi thu chi, chuyển khoản, quản lý nhiều tài khoản và xem báo cáo. Backend Go cung cấp API và hỗ trợ SQLite, MySQL, PostgreSQL. Frontend dùng Vue 3, TypeScript và Vite, có giao diện desktop và mobile riêng.

Chạy các lệnh dưới đây từ thư mục chứa `go.mod` và `package.json`. Đây là gốc repo. `origin` trỏ tới trackingWallet, `upstream` trỏ tới ezBookkeeping. Module Go hiện dùng đường dẫn `github.com/mayswind/ezbookkeeping`, kể cả khi checkout vào thư mục mang tên khác.

## Cấu trúc thư mục

| Đường dẫn | Vai trò |
| --- | --- |
| `trackingWallet.go`, `cmd/` | Điểm vào CLI, khởi tạo ứng dụng, đăng ký lệnh và route của web server. |
| `pkg/api/`, `pkg/services/` | Handler HTTP và nghiệp vụ phía backend. |
| `pkg/models/`, `pkg/datastore/` | Mô hình dữ liệu và truy cập cơ sở dữ liệu. |
| `src/views/`, `src/components/` | Màn hình và component Vue. Các thư mục `desktop/` và `mobile/` chứa giao diện tương ứng. |
| `src/stores/`, `src/models/`, `src/router/` | Trạng thái ứng dụng, mô hình phía client và điều hướng. |
| `src/locales/`, `src/styles/` | Bản dịch và kiểu hiển thị. |
| `conf/trackingWallet.ini`, `templates/`, `public/` | Cấu hình mặc định, template phía server và tài nguyên tĩnh. |
| `testdata/` | Dữ liệu mẫu dùng trong test, gồm nhiều định dạng giao dịch nhập từ file. |
| `skills/trackingWallet/` | Hướng dẫn và script thao tác với API của ứng dụng. |
| `docker/`, `Dockerfile`, `.github/workflows/` | Đóng gói container và các workflow CI. |

Khi sửa một tính năng dùng chung, kiểm tra cả hai giao diện trong `src/views/`. Nếu thay đổi dữ liệu gửi qua API, đối chiếu handler Go với model và store phía client. Sửa giao diện trong `src/` rồi build lại để tạo `dist/`.

## Build trên Windows

Cần Git. Backend cần Go theo phiên bản trong `go.mod` và GCC trên PATH để build với CGO. Frontend cần Node.js và npm. Đóng gói ZIP cần thêm lệnh `7z`. Các lệnh sau là những lựa chọn độc lập.

| Mục đích | Lệnh PowerShell | Kết quả |
| --- | --- | --- |
| Build backend | `.\build.ps1 backend` | `trackingWallet.exe` |
| Build frontend | `.\build.ps1 frontend` | `dist/` |
| Build cả ứng dụng và đóng gói | `.\build.ps1 package -Output trackingWallet.zip` | `trackingWallet.zip` |

Script build mặc định chạy lint và test. Bước lint frontend dùng ESLint với `--fix` nên có thể sửa file nguồn. Bước đóng gói tạo lại thư mục tạm `package/`. Xem thêm tùy chọn bằng `.\build.ps1 -Help`. Trên Linux/macOS, dùng `./build.sh package -o trackingWallet.tar.gz`.

## Chạy khi phát triển

1. Build backend bằng `.\build.ps1 backend`. Lần đầu, tạo các thư mục runtime bằng `New-Item -ItemType Directory -Force data, storage, log`. Chạy `.\trackingWallet.exe server run` tại root. Backend mặc định lắng nghe ở cổng 8080.
2. Mở terminal thứ hai tại root. Lần đầu hoặc sau khi đổi lockfile, chạy `npm ci`. Chạy `npm run serve` để khởi động Vite.
3. Mở `http://localhost:8081`. Vite tự cập nhật giao diện khi sửa mã và chuyển tiếp các request API tới backend ở cổng 8080 theo `vite.config.ts`.

Để chạy bản đóng gói, giải nén ZIP và chạy `.\trackingWallet.exe server run` trong thư mục vừa giải nén. Mở `http://localhost:8080`.

## Docker cục bộ trên WSL

Từ PowerShell, dùng `wallet-docker.ps1` để điều khiển Docker Compose trong distro `docker-host`. App chỉ lắng nghe trên loopback. Chính sách `restart: "no"` yêu cầu bật app thủ công sau khi Docker hoặc máy khởi động lại.

Trong container, chương trình chạy tại `/trackingWallet/trackingWallet`. Compose gắn các volume `trackingwallet_data`, `trackingwallet_storage` và `trackingwallet_logs` lần lượt vào `/trackingWallet/data`, `/trackingWallet/storage` và `/trackingWallet/log`.

| Lệnh | Tác dụng |
| --- | --- |
| `.\wallet-docker.ps1 build` | Build image từ mã nguồn hiện tại. |
| `.\wallet-docker.ps1 start` | Bật image đã build tại `http://localhost:8080`. Dùng `-Port 18080` nếu cổng đang bận. |
| `.\wallet-docker.ps1 status` hoặc `.\wallet-docker.ps1 logs` | Xem trạng thái hoặc 100 dòng log gần nhất. |
| `.\wallet-docker.ps1 stop` | Tắt app. |
| `.\wallet-docker.ps1 remove` | Xóa container, mạng Compose và image của project. Các volume dữ liệu, tệp đính kèm và log được giữ cho lần bật sau. |

Sau khi sửa mã nguồn hoặc chạy `remove`, chạy lại `build` rồi `start`. Build Docker dùng chế độ CI của repo, mặc định bỏ qua các lời gọi API tỷ giá trực tiếp. Để thử cả các nhà cung cấp bên ngoài, chạy `go test -count=1 ./pkg/exchangerates` trên Windows.

## Chạy test

| Phạm vi | Lệnh từ root |
| --- | --- |
| Toàn bộ backend và frontend | `npm run test:all` |
| Backend | `go test ./...` hoặc `npm run test:backend` |
| Một package Go | `go test ./pkg/services` |
| Frontend | `npm test` |

Chạy `npm ci` trước lần test frontend đầu tiên. `test:all` chạy bộ test Go trước, rồi chạy Vitest nếu backend thành công. Để giới hạn Vitest vào một file, dùng `npm test -- <đường-dẫn-file-test>`. Để kiểm tra kiểu TypeScript riêng, chạy `npx vue-tsc --noEmit`.
