# Dịch Giản 易簡 — hướng dẫn cho Claude

Đây là website Kinh Dịch của chủ kho `anhdk-code`. File này giúp một phiên Claude mới (không còn lịch sử chat cũ) làm đúng việc ngay từ đầu.

- Website đang chạy: https://anhdk-code.github.io/dich-gian/ (GitHub Pages, nhánh `main`, thư mục gốc)
- Kho: https://github.com/anhdk-code/dich-gian

## Về chủ trang và cách làm việc

- **Luôn trao đổi bằng tiếng Việt**, kể cả câu hỏi, nút bấm, tóm tắt.
- Chủ trang thích lối **tối giản, điềm tĩnh, có cấu trúc**. Giao diện tông **nâu đồng sẫm và xanh rêu**, không khí **thời Thương – Chu** (đồng thau gỉ xanh, mai rùa bói, thẻ tre, gương đồng, lôi văn). Giữ đúng tinh thần đó khi sửa giao diện.
- **Không đưa thông tin cá nhân của chủ trang lên website** (tên, tuổi, học vị, nghề nghiệp, tiểu sử). Bài viết dùng giọng chung, không kể đời tư thay chủ trang. Chỉ đưa nếu chủ trang tự viết và yêu cầu rõ.
- **Không chép hoặc "viết lại cho khác đi" bài của trang khác** (ví dụ kinhdichtam.com, dantocking.com). Bài phải là lời mới. Được trích cổ văn (Chu Dịch, Thập Dực, Luận Ngữ, Đạo Đức Kinh, Trung Dung, Mạnh Tử, Sử Ký…) vì đó là văn bản công cộng; trích đúng nguyên văn chữ Hán phồn thể và ghi rõ chương.
- Logo là **đồng tiền đồng trời tròn đất vuông** (một vạch liền, một vạch đứt). Không dùng lại kiểu con dấu son vuông chữ 易.
- Việc không đảo ngược được (xóa kho, xóa file, đổi chế độ công khai) phải hỏi chủ trang trước.

## Cấu trúc file

| File | Nội dung | Cần build lại? |
|---|---|---|
| `page.html` | Giao diện gốc (CSS + JS, không có `<html>/<head>/<body>`) | Có, sau mỗi lần sửa |
| `index.html` | Trang hoàn chỉnh cho GitHub Pages, **tạo tự động** từ `page.html` | Không sửa tay |
| `que-data.js` | `window.BAT_QUAI` và `window.QUE` (64 quẻ) | Không |
| `bai-viet.js` | `window.BAI_VIET`: mục **Chiêm nghiệm** | Không |
| `khong-lao.js` | `window.KHONG_LAO`: mục **Khổng – Lão** (`group`: `khong`, `lao`, `hop`) | Không |
| `build.ps1` | Tạo lại `index.html` từ `page.html` | |

Các trang dùng hash: `#nen-tang`, `#64-que`, `#que-1`…`#que-64`, `#khong-lao`, `#kl-<slug>`, `#chiem-nghiem`, `#bai-<slug>`, `#thu-phong`.

## Quy trình đăng một bài mới (việc làm hằng tuần)

1. **Chọn mục**: mặc định là Chiêm nghiệm (`bai-viet.js`). Bài về Khổng Tử, Lão Tử hoặc chỗ giao thoa Nho – Đạo thì vào `khong-lao.js` với `group` phù hợp. Không chắc thì hỏi chủ trang.
2. **Thêm một khối vào ĐẦU mảng** (bài mới hiện trước):

```js
{
  slug: 'ten-bai-khong-dau',          // chữ thường không dấu, số, gạch ngang; không trùng bài khác
  title: 'Tiêu đề bài',
  han: '易簡',                         // vài chữ Hán làm "nhãn" của bài
  tag: 'Chủ đề · Nguồn',              // ví dụ 'Gia đình · Quẻ Gia Nhân'
  lead: 'Một hai câu dẫn, hiện ở danh sách bài.',
  // group: 'khong' | 'lao' | 'hop',  // CHỈ dùng trong khong-lao.js
  html: `
<p>Đoạn văn.</p>
<h3>Tiêu đề nhỏ</h3>
<blockquote class="cite"><span class="han">原文漢字。</span>
<span class="src">Nguồn · chương</span>
<span class="tr">Dịch nghĩa tiếng Việt.</span></blockquote>
<ul><li>Ý một</li></ul>
<p>Nhắc tới quẻ thì gắn link: <a href="#que-15">Khiêm</a>.</p>
`
},
```

3. **Giữ nguyên lời của chủ trang.** Chỉ sửa chính tả, chia đoạn, thêm tiêu đề nhỏ, gắn link quẻ, và (nếu chủ trang muốn) thêm một câu trích cổ văn có nguồn. Thay đổi lớn về nội dung phải hỏi trước.
4. Trong chuỗi `html` không được có dấu backtick (`` ` ``). Dùng 「」 cho trích dẫn chữ Hán ngắn trong câu.
5. **Kiểm tra** file JS còn chạy: mở `index.html` bằng Edge headless (xem mục Công cụ) hoặc đếm số bài bằng một trang thử nạp file `.js`.
6. **Commit và đẩy** (xem mục Git), đợi GitHub Pages build xong (~1 phút), mở website kiểm tra bài mới.
7. Báo lại cho chủ trang: tiêu đề, mục, đường link trực tiếp tới bài (`https://anhdk-code.github.io/dich-gian/#bai-<slug>` hoặc `#kl-<slug>`).

## Văn phong

Câu ngắn, rõ, giọng người hiểu chuyện nói chuyện bình thường. Tránh câu kiểu "không phải X mà là Y", tránh gạch ngang chèn ý, tránh từ sáo rỗng. Mỗi bài 350–700 chữ, có 2–3 tiêu đề nhỏ, thường có một câu cổ văn kèm nguồn và dịch nghĩa.

## Công cụ trên máy Windows của chủ trang

- Git: `C:\Program Files\Git\cmd\git.exe` (có thể chưa có trong PATH của phiên cũ).
- GitHub CLI: `C:\Program Files\GitHub CLI\gh.exe`, đã đăng nhập tài khoản `anhdk-code`.
- Edge: `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe` (dùng `--headless=new --screenshot=...` để chụp kiểm tra).
- Nếu máy chưa có bản sao kho: `gh repo clone anhdk-code/dich-gian` rồi `git config core.longpaths true` (đường dẫn thư mục làm việc rất dài).

## Git

- Danh tính commit (email ẩn danh của GitHub):
  - `git config user.name "anhdk-code"`
  - `git config user.email "248131911+anhdk-code@users.noreply.github.com"`
- Windows PowerShell 5.1 làm hỏng tiếng Việt khi truyền thẳng vào `-m`. Viết lời commit tiếng Việt ra một file UTF-8 rồi dùng `git commit -F <file>`.
- Đẩy thẳng lên `main`: `git push origin main`.
- Kiểm tra Pages: `gh api repos/anhdk-code/dich-gian/pages/builds/latest --jq .status` (chờ `built`).

## Sửa giao diện

Sửa `page.html`, rồi chạy `powershell -ExecutionPolicy Bypass -File build.ps1` để tạo lại `index.html`. Commit cả hai file.
