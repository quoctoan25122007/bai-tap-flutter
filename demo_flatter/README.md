# Flutter Lab – Quản lý và hiển thị sản phẩm

Ứng dụng Flutter thực hành Widget, State, gọi REST API/JSON, hiển thị danh sách sản phẩm từ Supabase và mở trang chi tiết.

## Chức năng

- Đọc sản phẩm từ bảng Supabase REST API `public.product1`.
- Chuyển JSON thành model `Product`.
- Hiển thị dạng lưới, 8 sản phẩm/trang; tải lại và phân trang.
- Chạm sản phẩm để mở trang chi tiết (ảnh, tên, giá, danh mục, đánh giá, mô tả).
- Các màn hình hồ sơ sinh viên và danh sách công việc để thực hành `StatefulWidget`.

## Luồng dữ liệu

1. `ListSanphamSP.initState()` gọi `_loadProducts()`.
2. `SupabaseConnection.fetchProducts()` gửi HTTP GET đến `/rest/v1/product1`, yêu cầu JSON và tổng số bản ghi.
3. `Product.fromJson()` chuyển JSON thành đối tượng Dart.
4. `FutureBuilder<ProductPage>` hiển thị trạng thái tải, lỗi hoặc danh sách.
5. Người dùng chạm sản phẩm; `Navigator.push()` mở `ProductDetail` và truyền đối tượng sản phẩm.

## Cấu trúc chính

- `lib/main.dart`: khởi tạo ứng dụng và điều hướng.
- `lib/ListSanphamSP.dart`: tải, phân trang và hiển thị sản phẩm.
- `lib/ProductDetail.dart`: trang chi tiết.
- `lib/models/product.dart`: model và phân tích JSON.
- `lib/data/supabase_connection.dart`: HTTP client gọi Supabase REST API.
- `lib/Trang2.dart`: ví dụ quản lý công việc với `setState()`.
- `lib/data/taotbl_product1.sql`: tạo bảng và policy đọc dữ liệu.
- `lib/data/product1_rows.sql`: dữ liệu sản phẩm mẫu.

## Kết nối Supabase

Project URL được cấu hình trong `lib/data/supabase_connection.dart`. Ứng dụng sử dụng khóa `anon`/publishable ở phía client. Khóa này không thay thế bảo mật dữ liệu: bật RLS và chỉ cấp quyền cần thiết. Tuyệt đối không đưa `service_role` key, secret key hoặc mật khẩu vào ứng dụng/repository công khai.

Trong Supabase Dashboard:

1. Mở đúng project, vào **SQL Editor**.
2. Chạy toàn bộ `lib/data/taotbl_product1.sql` để tạo bảng, bật RLS và cấp quyền SELECT công khai cho dữ liệu sản phẩm.
3. Chạy `lib/data/product1_rows.sql` một lần để thêm dữ liệu mẫu. Không chạy lặp lại nếu các ID đã tồn tại.
4. Mở **Table Editor**, chọn `product1`, xác nhận có dữ liệu.
5. Nếu cần, kiểm tra **Project Settings → API → Data API** để bảo đảm bảng `public.product1` được expose.

Nếu ứng dụng báo HTTP 401/403, kiểm tra URL/anon key thuộc đúng project, quyền SELECT, policy RLS và Data API. Nếu danh sách trống, kiểm tra bảng đã có dữ liệu chưa.

## Chạy trên GitHub Codespaces

Codespaces hiện có thể không cài trình duyệt Chrome. Chạy Flutter web bằng web-server:

```bash
cd /workspaces/bai-tap-flutter/demo_flatter
flutter pub get
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

Sau đó mở tab **Ports**, đặt cổng 8080 là **Public** nếu cần chia sẻ, rồi bấm **Open in Browser**. Không cần `-d chrome`.

## Kiểm thử và phân tích

```bash
flutter test
flutter analyze
```

Nếu mã trong Codespaces chưa cập nhật theo GitHub, chạy ở thư mục repository:

```bash
cd /workspaces/bai-tap-flutter
git pull origin main
```

Sau đó chạy lại `flutter test` trong thư mục `demo_flatter`.

## Build web

```bash
flutter build web
```

Thư mục đầu ra là `build/web`. Push mã nguồn lên GitHub không tự động tạo website công khai; muốn có website cần triển khai thư mục này lên hosting.
