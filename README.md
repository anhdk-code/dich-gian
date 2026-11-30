# Dịch Giản 易簡

Website tĩnh về Kinh Dịch, đọc theo lối giản dị và có cấu trúc: từ móng lên mái.
Giao diện mang không khí thời Thương – Chu: nền đồng thau gỉ xanh, mai rùa bói, cổ văn viết dọc trên thẻ tre, bát quái trên gương đồng.

## Nội dung

- **Nền tảng**: ba nghĩa của chữ Dịch, Thái cực sinh Bát quái, Tiên thiên và Hậu thiên, cấu trúc sáu hào, ngũ hành, thứ tự 64 quẻ, Thập Dực.
- **64 quẻ**: quái từ và Đại Tượng (cổ văn), đại ý, ứng dụng, phân tích đắc vị, đắc trung, ứng, cùng hỗ quái, quẻ thác, quẻ tổng.
- **Khổng – Lão**: 20 bài về Khổng Tử, Lão Tử và Kinh Dịch.
- **Chiêm nghiệm**: các bài viết ngắn về Dịch trong đời sống.

## Cấu trúc thư mục

| File | Vai trò |
|---|---|
| `index.html` | Trang hoàn chỉnh để đưa lên hosting (được tạo từ `page.html`) |
| `page.html` | Bản gốc của giao diện |
| `que-data.js` | Dữ liệu Bát quái và 64 quẻ |
| `khong-lao.js` | Chuyên mục Khổng – Lão |
| `bai-viet.js` | Chuyên mục Chiêm nghiệm |
| `build.ps1` | Tạo lại `index.html` sau khi sửa `page.html` |

## Sửa nội dung

- Thêm bài viết: mở `khong-lao.js` hoặc `bai-viet.js`, làm theo hướng dẫn ở đầu file. Không cần chạy lại build.
- Sửa giao diện: sửa `page.html`, rồi chạy:

```powershell
powershell -ExecutionPolicy Bypass -File build.ps1
```

## Bản quyền

Cổ văn Chu Dịch, Luận Ngữ, Đạo Đức Kinh và các kinh điển khác là văn bản công cộng.
Phần giảng giải, bài viết và hình vẽ thuộc về Dịch Giản.
