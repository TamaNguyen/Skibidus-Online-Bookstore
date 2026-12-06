# CSS - Cấu trúc và thứ tự nạp

Trước đây toàn bộ nằm trong một file `style.css` (~3.970 dòng). Nay đã tách
theo từng trang để dễ đọc, dễ sửa và dễ tìm kiếm.

## Danh sách file (theo thứ tự nạp)

| # | File | Dòng | Nội dung |
|---|------|-----:|----------|
| 1 | `reset.css` | 64 | Chuẩn hoá lại mặc định của trình duyệt |
| 2 | `base.css` | 114 | Biến màu/font/kích thước, `box-sizing`, style gốc cho `body`, tiêu đề |
| 3 | `components.css` | 761 | `.container`, `.section`, `.btn`, `.tag`, khung ảnh, **thẻ sách**, khối `:target` (`.confirm`, `.notice`) và **khối 404** (`.not-found`) + responsive |
| 4 | `layout.css` | 445 | Header, menu, ô tìm kiếm, footer + responsive của chúng |
| 5 | `home.css` | 449 | Hero, thể loại, banner, vì sao chọn, đánh giá, nhận tin (chỉ trang chủ) |
| 6 | `login.css` | 186 | Trang đăng nhập và đăng ký (`account/login.html`, `account/register.html`) |
| 7 | `book.css` | 435 | Trang chi tiết sách (chứa cả `.breadcrumb` và `.qty` dùng lại) |
| 8 | `cart.css` | ~480 | Trang giỏ hàng (khối `.cart-summary` dùng lại + `.cart-account` “đang đăng nhập”) |
| 9 | `orders.css` | ~230 | Trang lịch sử mua hàng: thẻ đơn, nhãn trạng thái, dòng sách trong đơn |
| 10 | `admin.css` | ~860 | Trang quản trị: bố cục, sidebar, thanh trên, chuyển mục bằng `:target` (thẻ `.metric` dùng `clamp()` cho số liệu, `.chart__bar` có `min-width: 0` + `prefers-reduced-motion`) |
| 11 | `admin-data.css` | ~650 | Trang quản trị: bảng dữ liệu, bộ lọc, form, `.status-flow`, khung xem trước |
| 12 | `checkout.css` | ~470 | Trang thanh toán + chọn địa chỉ (`.address-*`) |
| 13 | `search.css` | 535 | Trang tìm kiếm: ô tìm kiếm lớn, bộ lọc, danh sách kết quả, thanh phân trang |
| 14 | `category.css` | ~1.075 | Trang thể loại: hero tối, lưới kệ sách nổi bật, thanh phân trang, bảng liệt kê chức năng |
| 15 | `contact.css` | 346 | Trang liên hệ + FAQ (chỉ trang `info/contact.html`) |
| 16 | `danh-gia.css` | ~490 | Trang đánh giá (`info/danh-gia.html`): điểm tổng kết, phân bố sao, lọc radio `:checked`, phân trang `:target`, biểu mẫu chấm sao |
| 17 | `khuyen-mai.css` | ~480 | Trang khuyến mãi (`info/khuyen-mai.html`): dải số liệu, lọc radio `:checked`, thẻ mã giảm giá kiểu vé, cách dùng mã |
| 18 | `featured.css` | ~400 | Trang sách nổi bật (`featured/noi-bat.html`): khối spotlight 1 cuốn, dải số liệu, bảng xếp hạng top 5, lưới bộ sưu tập, khối kêu gọi |
| 19 | `tin-tuc.css` | ~270 | Trang tin tức (`info/tin-tuc.html`): bài viết đầu trang, lưới thẻ bài viết, bản tin ngắn, mở bài bằng `<details>` |
| 20 | `info.css` | ~485 | Trang nội dung tĩnh (`info/gioi-thieu`, `tuyen-dung`, `hop-tac`, `chinh-sach-doi-tra`, `chinh-sach-van-chuyen`, `bao-mat-thong-tin`): đầu trang `.info-head` căn trái theo cột đọc, mục lục đánh số, khối chữ dài `.article` (h2 gắn thanh nhấn, rule dùng `>`/:not([class]) để không đè khối phụ), dải số liệu, thẻ giá trị, dòng thời gian, các bước, thẻ tuyển dụng, bảng chính sách, khung ghi chú |
| 21 | `compat.css` | 69 | Fallback cho trình duyệt cũ - **luôn nạp cuối cùng** |

> `profile.css` (~860 dòng) nạp sau `layout.css` cho riêng trang cá nhân đã
> đăng nhập: thẻ độc giả, thống kê, đơn gần đây, biểu mẫu hồ sơ và bảo mật.
>
> Thứ tự trong bảng là thứ tự ưu tiên (cascade). Nếu thêm file mới, hãy chèn
> đúng vị trí để các file sau vẫn được ghi đè lên file trước.

## Trang nạp những file nào

| Trang | Nạp thêm (sau `reset.css`) |
|-------|---------------------------|
| `index.html` | base → components → layout → home → compat |
| `books/book-*.html` | base → components → layout → book → compat |
| `shop/cart.html` | base → components → layout → **book** → cart → compat |
| `shop/checkout.html` | base → components → layout → **book** → **cart** → checkout → compat |
| `shop/order-confirmation.html` | như `shop/checkout.html` (trang xác nhận & lưu đơn) |
| `account/login.html` | base → components → layout → login → compat |
| `account/register.html` | như `account/login.html` (trang đăng ký người mua) |
| `account/profile-da-dang-nhap.html` | base → components → layout → profile → compat |
| `account/orders.html` | base → components → layout → **book** → **cart** → orders → compat |
| `admin/admin*.html` | base → components → layout → admin → admin-data → compat |
| `search/search.html` | base → components → layout → search → compat |
| `categories/the-loai.html` | base → components → layout → **book** → category → compat |
| `categories/the-loai-*.html` | như trên |
| `info/contact.html` | base → components → layout → contact → compat |
| `info/danh-gia.html` | base → components → layout → **home** → **contact** → danh-gia → compat |
| `info/khuyen-mai.html` | base → components → layout → **home** → **contact** → khuyen-mai → compat |
| `info/tin-tuc.html` | base → components → layout → **home** → tin-tuc → compat |
| `info/gioi-thieu.html`, `info/tuyen-dung.html`, `info/hop-tac.html`, `info/chinh-sach-doi-tra.html`, `info/chinh-sach-van-chuyen.html`, `info/bao-mat-thong-tin.html`, `info/dieu-khoan-su-dung.html` | base → components → layout → info → compat |
| `404.html` | base → components → layout → compat (khối `.not-found` nằm trong components.css) |
| `featured/noi-bat.html` | base → components → layout → featured → compat |

`info/danh-gia.html` nạp thêm `home.css` (dùng lại `.review*`) và `contact.css`
(dùng lại `.contact-*` và `.faq`); `info/khuyen-mai.html` nạp thêm `home.css`
(dùng lại `.promo`) và `contact.css` (`.faq`) — cùng kiểu dùng lại như
`shop/cart.html` / `shop/checkout.html` đã làm với `.breadcrumb` và `.cart-summary`.

`index.html` là trang duy nhất ở thư mục gốc, các trang còn lại nằm trong thư mục
theo nhóm (`books/`, `categories/`, `shop/`, `search/`, `account/`, `admin/`,
`info/`). Vì vậy mỗi trang trong thư mục con trỏ tới CSS bằng `../assets/css/…`.

`shop/cart.html` và `shop/checkout.html` nạp thêm `book.css` / `cart.css` vì chúng dùng
lại `.breadcrumb`, `.qty` (trang sách) và `.cart-summary` (trang giỏ).

## Font chữ - tại sao KHÔNG dùng Georgia

`--font-heading` phải là font **có đủ ký tự tiếng Việt** (ế, ộ,ữ, ạ, ị...).

- `georgia.ttf` (219 KB) **không** chứa các ký tự này. Nếu Georgia ở đầu stack,
  mỗi chữ có dấu sẽ rơi về font khác: cả từ bị trộn hai kiểu chữ giữa chừng, và
  **mỗi trình duyệt chọn font thay thế khác nhau** nên Chrome/Edge trông khác
  Firefox (đây từng là lỗi "font bị lạ trên Chrome").
- `--font-heading: "Times New Roman", Times, serif` - Times New Roman có đủ dấu
  tiếng Việt trên Windows/macOS/Linux, cả 4 kiểu (regular/bold/italic/bold).
- Không dùng `-webkit-font-smoothing: antialiased`: Firefox bỏ qua khai báo đó
  nên Chrome/Safari trên macOS sẽ làm chữ mảnh hơn, lệch giữa các trình duyệt.

Kiểm tra coverage của một font (PowerShell):

```powershell
Add-Type -AssemblyName PresentationCore
$g = New-Object System.Windows.Media.GlyphTypeface([Uri]"C:\Windows\Fonts\times.ttf")
$g.CharacterToGlyphMap.ContainsKey(0x1EBF)   # True nếu có chữ "ế"
```

