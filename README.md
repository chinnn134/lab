# 9 Flutter Labs — Lập trình đa nền tảng

Bộ source viết mới dựa trên tên 9 lab trong đề bài, không phải source gốc của khóa học. Mỗi lab độc lập. Hai mục Team project không nằm trong bộ này.

**Trạng thái:** đã tạo source Dart, pubspec, tài nguyên, test và script. Chưa build hoặc chạy Flutter trong môi trường tạo file (không có SDK, không truy cập được máy chủ tải SDK). Chưa có ảnh/video thực tế và chưa đưa lên GitHub/Drive. Các thư mục platform được tạo tự động bằng Flutter SDK trên máy người dùng.

## 1. Khởi tạo trên Windows

Giải nén, mở PowerShell tại thư mục `flutter_9_labs`.

```powershell
flutter --version
flutter doctor
flutter devices
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

Cần Flutter stable hiện đại, Dart 3.5+ (nên dùng SDK mới nhất đang cài), mạng Internet để tải packages. Với Android, cài SDK và chấp nhận licenses (`flutter doctor --android-licenses`). `setup.ps1` tạo Android/Web, giữ nguyên code đã viết, thêm quyền Internet/GPS cho Clima. iOS cần macOS/Xcode; chạy script bằng PowerShell 7 trên macOS để tạo cả iOS. Nếu dùng iOS, áp dụng thêm các cấu hình từ tài liệu geolocator và kiểm tra build trên thiết bị thật.

## 2. Chạy từng lab

```powershell
cd lab01_i_am_rich
flutter run -d chrome
```

Hoặc `flutter run -d <device-id>` (xem ID bằng `flutter devices`). Nhấn `q` để dừng. Đổi sang thư mục lab khác và chạy tương tự. Không chạy từ thư mục gốc vì đây là monorepo chứa 9 dự án độc lập.

```powershell
cd ..
powershell -ExecutionPolicy Bypass -File .\check.ps1
```

Script này format code, chạy analyze và test của từng lab. Test Clima chỉ kiểm tra parsing dữ liệu mẫu, không thay thế kiểm thử kết nối thật. Lab 5 cần kiểm tra âm thanh thủ công. Nếu gặp lỗi phụ thuộc, xem `flutter doctor -v`, `flutter pub get`, và thông báo lỗi cụ thể.

## 3. Ghi hình/chụp ảnh thực tế

- Trên Android, bật USB debugging, kết nối thiết bị hoặc dùng emulator. Kiểm tra `adb devices`.
- Mở ứng dụng cần demo trên thiết bị. Tại terminal thứ hai (thư mục gốc), chạy lệnh dưới đây. Nếu nhiều thiết bị, thêm `-Serial <adb-id>`.

```powershell
powershell -ExecutionPolicy Bypass -File .\capture.ps1 -Lab 3 -Mode screenshot -Name before
powershell -ExecutionPolicy Bypass -File .\capture.ps1 -Lab 3 -Mode screenshot -Name after
powershell -ExecutionPolicy Bypass -File .\capture.ps1 -Lab 3 -Mode video -Name demo -Seconds 45
```

Ảnh/video sẽ nằm trong `evidence/lab03/`. Đổi số lab từ 1 đến 9. Video Android screenrecord có thể không có âm thanh; dùng OBS hoặc trình quay màn hình thiết bị hỗ trợ thu âm cho Xylophone. Khi chạy Chrome, có thể dùng Windows Snipping Tool (`Win+Shift+S`), hoặc OBS để quay cửa sổ Chrome có âm thanh. Không dùng ảnh mô phỏng thay minh chứng chạy thật.

## 4. Nộp GitHub

Tạo repository trống tên `flutter-9-labs`, không chọn tạo README khi tạo repo. Sau khi chạy setup và kiểm tra bài:

```bash
git init
git add .
git commit -m "feat: complete nine Flutter course labs"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/flutter-9-labs.git
git push -u origin main
```

Thay YOUR_USERNAME bằng tài khoản của bạn. Nếu giảng viên yêu cầu source riêng từng bài, lấy link đến từng thư mục lab trên GitHub. Kiểm tra quyền xem repo (public hoặc mời đúng giảng viên nếu private). Không commit khóa API hoặc mật khẩu. Thư mục evidence bị loại khỏi git để tránh video nặng.

## 5. Nộp Google Drive

Tạo thư mục `MSSV_HoTen_Flutter_9_Labs`, tải lên file báo cáo đã điền, ZIP source (nếu yêu cầu) và thư mục `evidence` gồm 9 thư mục con. Chia sẻ cho giảng viên hoặc Anyone with the link – Viewer nếu được phép, kiểm tra mở link. Dán link GitHub và Drive vào báo cáo. Xem `BAO_CAO_9_LAB.md` để lấy mô tả và kịch bản demo từng bài.

## 6. Lưu ý thiết kế

- Lab 2: số điện thoại, email và avatar là dữ liệu mẫu; thay trước khi nộp.
- Lab 5: 7 âm thanh WAV được tổng hợp riêng, dùng package audioplayers.
- Lab 8: phân loại BMI tham khảo cho người trưởng thành, không chẩn đoán y tế.
- Lab 9: dùng Open-Meteo (không cần API key cho mục đích phi thương mại theo điều khoản), lấy điều kiện thời tiết mô hình hiện tại, không giả dữ liệu. Tìm tên thành phố trả về kết quả phù hợp đầu tiên; cần Internet. GPS trên web cần localhost hoặc HTTPS và cấp quyền trình duyệt.
