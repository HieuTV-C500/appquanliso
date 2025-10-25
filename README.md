# Finance Manager App

Ứng dụng quản lý tài chính cá nhân được xây dựng bằng Flutter.

## Tính năng

- 📊 **Quản lý giao dịch**: Thêm, xem, chỉnh sửa và xóa các giao dịch thu nhập và chi tiêu
- 📈 **Thống kê và báo cáo**: Xem biểu đồ và phân tích chi tiêu theo danh mục
- 💰 **Quản lý ngân sách**: Đặt và theo dõi giới hạn chi tiêu cho từng danh mục
- 🔍 **Tìm kiếm và lọc**: Tìm kiếm giao dịch và lọc theo loại, danh mục
- 📱 **Giao diện hiện đại**: Thiết kế Material Design 3 với hỗ trợ theme sáng/tối
- 🇻🇳 **Hỗ trợ tiếng Việt**: Giao diện hoàn toàn bằng tiếng Việt

## Cài đặt

1. Clone repository này
2. Chạy `flutter pub get` để cài đặt các dependencies
3. Chạy `flutter run` để khởi động ứng dụng

## Dependencies chính

- `sqflite`: Database local để lưu trữ giao dịch
- `intl`: Định dạng ngày tháng và tiền tệ
- `fl_chart`: Biểu đồ thống kê
- `google_fonts`: Font chữ
- `shared_preferences`: Lưu trữ cài đặt người dùng

## Cấu trúc thư mục

```
lib/
├── app/
│   ├── app.dart
│   └── theme/
│       └── app_theme.dart
├── data/
│   ├── models/
│   │   └── transaction_model.dart
│   └── services/
│       └── database_service.dart
└── presentation/
    ├── navigation/
    │   └── app_router.dart
    ├── pages/
    │   ├── home/
    │   ├── add_transaction/
    │   ├── transactions/
    │   ├── statistics/
    │   ├── budget/
    │   └── settings/
    └── widgets/
        ├── summary_card.dart
        └── transaction_card.dart
```

## Hình ảnh ứng dụng

_(Thêm screenshot khi có)_

## Đóng góp

Pull requests được hoan nghênh! Vui lòng tạo issue trước khi thực hiện các thay đổi lớn.

## License

MIT License
