# Lab 09 — Clima

## Mô tả ứng dụng
Ứng dụng lấy dữ liệu thời tiết hiện tại từ Open-Meteo theo thành phố hoặc tọa độ GPS. Hiển thị nhiệt độ, độ ẩm, nhiệt độ cảm nhận, gió và xử lý lỗi.

## Kiến thức
http, geolocator, REST API, JSON, Future, async/await.

## Chạy ứng dụng
Từ thư mục gốc chạy `setup.ps1` một lần, sau đó mở terminal tại thư mục này:

```bash
flutter run -d chrome
```
Hoặc chạy `flutter run -d <device-id>` trên thiết bị Android.

## Demo
Kết nối Internet; tìm Da Nang, thử Hanoi, bấm biểu tượng GPS và cấp quyền; thử thành phố không tồn tại.

## Ảnh cần chụp
Thời tiết thành phố và kết quả GPS hoặc lỗi tìm kiếm.
