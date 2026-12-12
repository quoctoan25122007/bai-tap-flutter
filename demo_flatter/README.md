# Flutter Lab – Quản lý và hiển thị sản phẩm

Ứng dụng Flutter dùng để thực hành Widget, State, gọi API/JSON, hiển thị danh sách sản phẩm và mở trang chi tiết.

## Chức năng chính

- Lấy danh sách sản phẩm từ bảng Supabase REST API `public.product1`.
- Chuyển JSON thành đối tượng `Product`.
- Hiển thị sản phẩm dạng lưới, 8 sản phẩm mỗi trang.
- Phân trang và tải lại dữ liệu.
- Chạm vào một sản phẩm để mở trang chi tiết.
- Trang chi tiết hiển thị ảnh, tên, giá, danh mục, đánh giá và mô tả.
- Có các màn hình hồ sơ sinh viên và danh sách công việc để thực hành StatefulWidget.

## Cấu trúc mã nguồn

- `lib/main.dart`: khởi tạo MaterialApp và điều hướng.
- `lib/ListSanphamSP.dart`: gọi dữ liệu, quản lý trạng thái tải/phân trang và hiển thị danh sách.
- `lib/ProductDetail.dart`: giao diện chi tiết sản phẩm.
- `lib/models/product.dart`: model Product và phân tích JSON.
- `lib/data/supabase_connection.dart`: gửi HTTP GET đến Supabase REST API.
- `lib/Trang2.dart`: ví dụ StatefulWidget, setState và quản lý danh sách công việc.
- `lib/data/taotbl_product1.sql`: câu lệnh tạo bảng.
- `lib/data/product1_rows.sql`: dữ liệu mẫu.

## Luồng dữ liệu sản phẩm

1. `ListSanphamSP.initState()` gọi `_loadProducts()`.
2. `SupabaseConnection.fetchProducts()` gửi HTTP GET đến `/rest/v1/product1`, yêu cầu dữ liệu JSON và tổng số bản ghi.
3. `Product.fromJson()` chuyển từng JSON object thành đối tượng Dart.
4. `FutureBuilder<ProductPage>` hiển thị trạng thái đang tải, lỗi hoặc danh sách sản phẩm.
5. Khi người dùng chạm vào thẻ sản phẩm, `Navigator.push()` mở `ProductDetail` và truyền đối tượng `Product` qua constructor.

## Widget và State được sử dụng

- `StatelessWidget`: phù hợp với màn hình chỉ nhận dữ liệu để hiển thị, ví dụ `ProductDetail`.
- `StatefulWidget`: dùng khi giao diện thay đổi theo dữ liệu, ví dụ `ListSanphamSP` và `Trang2`.
- `setState()`: yêu cầu Flutter dựng lại giao diện sau khi thay đổi trang hoặc danh sách công việc.
- `FutureBuilder`: cập nhật giao diện theo trạng thái của tác vụ bất đồng bộ.
- `GridView.builder`: tạo danh sách sản phẩm dạng lưới.
- `Navigator` và `MaterialPageRoute`: điều hướng sang trang chi tiết.

## Cấu hình Supabase

Ứng dụng đang dùng project URL và khóa `anon` trong `lib/data/supabase_connection.dart`. Khóa anon/publishable được thiết kế để dùng ở client, nhưng **không thay thế bảo mật dữ liệu**. Phải bật Row Level Security (RLS), cấp quyền SELECT tối thiểu và tạo policy phù hợp cho bảng `product1`. Tuyệt đối không đưa `service_role` key hoặc mật khẩu vào ứng dụng hay repository công khai.

Nếu API trả về 401/403 hoặc không có dữ liệu, kiểm tra:
- URL và anon key có thuộc đúng Supabase project không.
- Bảng `product1` đã được tạo và có dữ liệu chưa.
- Data API đã expose bảng `product1` chưa.
- Role `anon` có quyền SELECT và policy RLS cho phép đọc dữ liệu chưa.

## Chạy ứng dụng

Từ thư mục `demo_flatter`:

```bash
flutter pub get
flutter run -d chrome
```

Chạy kiểm thử:

```bash
flutter test
```

Build bản web:

```bash
flutter build web
```

Thư mục build đầu ra là `build/web`. Muốn người khác truy cập bằng URL công khai, cần triển khai thư mục này lên một dịch vụ hosting; push mã nguồn lên GitHub chưa tự tạo website.

## SQL

Chạy lần lượt trong Supabase SQL Editor:
1. Nội dung `lib/data/taotbl_product1.sql` để tạo bảng.
2. Nội dung `lib/data/product1_rows.sql` để thêm dữ liệu mẫu (chỉ chạy một lần nếu ID đã tồn tại).
