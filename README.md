# YouTube Pro VN v4.4 (GitHub APK Builder)

## Các tệp trong gói ZIP
- `index.html`: Giao diện YouTube Pro VN v4.4 đã bổ sung **nút kính lúp tìm kiếm** gọn đẹp trên điện thoại, chạy trực tiếp YouTube 0 QC trong APK và tự có dữ liệu xem thử khi mở bằng trình duyệt.
- `icon.png`: Biểu tượng ứng dụng YouTube Pro VN (512×512).
- `supabase_schema.sql`: Cấu trúc bảng Supabase (tùy chọn).
- `.github/workflows/build-apk.yml`: Workflow GitHub Actions tự động biên dịch file `YouTube-Pro-VN.apk` có chạy nền tắt màn hình, PiP, giọng nói tiếng Việt và đăng nhập YouTube gốc.

## Cách build file APK trên GitHub
1. Giải nén file ZIP và đẩy toàn bộ thư mục/file (bao gồm cả `.github/workflows/build-apk.yml`) lên nhánh `main` của Repository GitHub.
2. Mở tab **Actions**, đợi tiến trình **Build YouTube Pro VN APK** chuyển dấu tích xanh (2–3 phút).
3. Vào mục **Releases** ở cột phải Repo để tải `YouTube-Pro-VN.apk` về cài lên điện thoại Android.
