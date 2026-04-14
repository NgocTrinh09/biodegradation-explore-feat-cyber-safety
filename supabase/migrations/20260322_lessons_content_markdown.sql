-- ===================================
-- MIGRATION: Chuyển toàn bộ lessons.content sang Markdown
-- Chỉ UPDATE bảng public.lessons (cột content). Không đụng bảng khác.
-- ===================================

-- 1101 — Cách đặt mật khẩu mạnh
UPDATE public.lessons
SET content = $md1101$
# 1. Mật khẩu mạnh là gì?

Mật khẩu mạnh là mật khẩu khó đoán, khó bị bẻ khóa và đủ dài.

**Một mật khẩu mạnh thường:**
- Có ít nhất 8-12 ký tự
- Bao gồm chữ hoa, chữ thường, số và ký tự đặc biệt
- Không chứa thông tin cá nhân dễ đoán

# 2. Vì sao mật khẩu yếu dễ bị lộ?

Mật khẩu yếu có thể bị đoán qua:
- Thử nhiều lần tự động (brute-force)
- Dữ liệu rò rỉ từ các vụ tấn công trước
- Thông tin cá nhân công khai trên mạng xã hội

# 3. Ví dụ mật khẩu yếu cần tránh

- `123456`
- `password`
- `abc123`
- `qwerty`
- `tenban2008`

# 4. Ví dụ mật khẩu an toàn hơn

- `MyDog2024!`
- `BlueSky!82`
- `StudY@Secure1`

# 5. Quy tắc quan trọng

- **Không dùng chung** một mật khẩu cho nhiều tài khoản
- **Đổi mật khẩu** định kỳ nếu nghi ngờ bị lộ
- **Ưu tiên** dùng trình quản lý mật khẩu
$md1101$
WHERE id = '00000000-0000-0000-0000-000000001101';

-- 1102 — Bật xác thực 2 lớp (2FA)
UPDATE public.lessons
SET content = $md1102$
# 1. Xác thực 2 lớp (2FA) là gì?

2FA là bước bảo mật thứ hai ngoài mật khẩu.

Khi đăng nhập, bạn cần nhập thêm mã xác thực (OTP) hoặc xác nhận từ ứng dụng.

# 2. Lợi ích của 2FA

- Giảm rủi ro bị chiếm tài khoản khi lộ mật khẩu
- Ngăn truy cập trái phép từ thiết bị lạ
- Tăng mức an toàn cho email, mạng xã hội, ngân hàng

# 3. Nên dùng 2FA theo cách nào?

- **Ưu tiên** ứng dụng Authenticator (Google Authenticator, Microsoft Authenticator...)
- Có thể dùng SMS nhưng cần cẩn trọng nguy cơ chiếm SIM
- Luôn lưu mã khôi phục (backup codes) ở nơi an toàn

# 4. Những điều tuyệt đối không làm

- Không gửi mã OTP cho bất kỳ ai
- Không chụp màn hình rồi đăng công khai mã xác thực
- Không tắt 2FA khi chưa có lý do cần thiết
$md1102$
WHERE id = '00000000-0000-0000-0000-000000001102';

-- 2201 — Dấu hiệu email giả mạo
UPDATE public.lessons
SET content = $md2201$
# 1. Dấu hiệu thường gặp của email giả mạo

- Địa chỉ người gửi lạ hoặc gần giống tên miền thật
- Nội dung hối thúc: "Xác minh ngay", "Tài khoản sắp bị khóa"
- Nhiều lỗi chính tả, câu chữ bất thường
- Có link lạ hoặc file đính kèm không rõ nguồn

# 2. Cách kiểm tra nhanh trước khi thao tác

- Kiểm tra kỹ tên miền người gửi
- Di chuột lên liên kết để xem URL thật
- Đối chiếu nội dung với thông báo chính thức từ dịch vụ

# 3. Khi nào cần đặc biệt cảnh giác?

- Email yêu cầu nhập mật khẩu/OTP
- Email yêu cầu chuyển tiền hoặc gửi thông tin cá nhân
- Email thông báo trúng thưởng, hoàn tiền bất thường

# 4. Nguyên tắc vàng

Không nhấp link và không tải file đính kèm nếu chưa xác minh người gửi.
$md2201$
WHERE id = '00000000-0000-0000-0000-000000002201';

-- 2202 — Xử lý khi nghi ngờ lừa đảo
UPDATE public.lessons
SET content = $md2202$
# 1. Bước 1: Dừng lại ngay

- Không bấm tiếp vào liên kết
- Không tải thêm tệp đính kèm
- Không nhập thêm thông tin cá nhân

# 2. Bước 2: Báo cáo

- Báo cho bộ phận IT/giáo viên phụ trách (nếu trong trường học)
- Báo cáo email lừa đảo trên nền tảng bạn đang dùng

# 3. Bước 3: Khắc phục nếu đã lỡ nhập thông tin

- Đổi mật khẩu ngay lập tức
- Đăng xuất khỏi các thiết bị lạ
- Bật/kiểm tra lại xác thực 2 lớp

# 4. Bước 4: Theo dõi

- Kiểm tra lịch sử đăng nhập
- Theo dõi thông báo bất thường từ tài khoản
- Cảnh báo bạn bè/người thân nếu có khả năng lan rộng
$md2202$
WHERE id = '00000000-0000-0000-0000-000000002202';

-- 3301 — Thiết lập quyền riêng tư
UPDATE public.lessons
SET content = $md3301$
# 1. Vì sao cần thiết lập quyền riêng tư?

Quyền riêng tư giúp bạn kiểm soát ai có thể xem, bình luận và liên hệ với bạn trên mạng xã hội.

# 2. Các thiết lập nên kiểm tra

- Chế độ tài khoản: Công khai hay Riêng tư
- Người xem story, bài đăng, danh sách bạn bè
- Quyền gắn thẻ (tag) và nhắc tên (mention)
- Tắt chia sẻ vị trí theo thời gian thực

# 3. Kiểm tra ứng dụng liên kết

- Xem danh sách app bên thứ ba có quyền truy cập
- Thu hồi quyền với app không còn sử dụng
- Tránh cấp quyền quá mức (đọc danh bạ, tin nhắn, vị trí...)

# 4. Thói quen tốt

- Rà soát quyền riêng tư mỗi 1-2 tháng
- Không đăng công khai lịch trình di chuyển
- Chỉ kết bạn với người bạn thực sự biết
$md3301$
WHERE id = '00000000-0000-0000-0000-000000003301';

-- 3302 — Nhận biết rò rỉ thông tin cá nhân
UPDATE public.lessons
SET content = $md3302$
# 1. Dữ liệu cá nhân nhạy cảm gồm gì?

- CCCD/CMND, hộ chiếu, giấy tờ tùy thân
- Số điện thoại, địa chỉ nhà, email chính
- Mã OTP, thông tin tài khoản ngân hàng
- Vé máy bay, hóa đơn có mã QR, mã đặt chỗ

# 2. Nguy cơ khi đăng công khai

- Bị giả mạo danh tính
- Bị lừa đảo qua social engineering
- Bị thu thập dữ liệu để chiếm tài khoản

# 3. Cách chia sẻ an toàn

- Che/mờ thông tin nhạy cảm trước khi đăng ảnh
- Hạn chế đăng ảnh chụp màn hình chứa thông tin riêng
- Cẩn trọng với các "câu hỏi vui" thu thập dữ liệu cá nhân

# 4. Rà soát định kỳ

- Kiểm tra lại bài cũ và xóa nội dung quá nhạy cảm
- Thiết lập lại phạm vi người xem nếu cần
$md3302$
WHERE id = '00000000-0000-0000-0000-000000003302';

-- 4401 — Rủi ro khi dùng Wi-Fi công cộng
UPDATE public.lessons
SET content = $md4401$
# 1. Wi-Fi công cộng có rủi ro gì?

- Dữ liệu có thể bị nghe lén nếu kết nối không an toàn
- Dễ gặp điểm phát sóng giả mạo (fake hotspot)
- Thiết bị có thể bị tấn công nếu chia sẻ mạng sai cấu hình

# 2. Dấu hiệu mạng không an toàn

- Tên Wi-Fi gần giống tên chính thức nhưng khác ký tự
- Yêu cầu cài ứng dụng lạ để truy cập mạng
- Tự động chuyển hướng đến trang đăng nhập đáng ngờ

# 3. Khi dùng Wi-Fi công cộng, nên tránh

- Đăng nhập tài khoản ngân hàng
- Giao dịch thanh toán trực tuyến
- Truy cập dữ liệu nội bộ quan trọng

# 4. Quy tắc an toàn nhanh

- Xác minh đúng tên Wi-Fi với nhân viên
- Chỉ dùng cho tác vụ cơ bản, ít nhạy cảm
- Ngắt kết nối ngay khi dùng xong
$md4401$
WHERE id = '00000000-0000-0000-0000-000000004401';

-- 4402 — Thực hành an toàn khi kết nối
UPDATE public.lessons
SET content = $md4402$
# 1. Trước khi kết nối

- Tắt chế độ tự động kết nối Wi-Fi
- Tắt Bluetooth nếu không cần thiết
- Kiểm tra tên mạng chính thức

# 2. Trong khi sử dụng

- Ưu tiên dùng VPN uy tín để mã hóa kết nối
- Chỉ truy cập website có HTTPS
- Không nhập thông tin nhạy cảm trên trang lạ

# 3. Sau khi dùng xong

- Chọn "Quên mạng" (Forget network)
- Đăng xuất khỏi các dịch vụ đã đăng nhập
- Tắt Wi-Fi khi không cần nữa

# 4. Lưu ý thêm

Nếu có thể, dùng 4G/5G cá nhân thay vì Wi-Fi công cộng cho tác vụ quan trọng.
$md4402$
WHERE id = '00000000-0000-0000-0000-000000004402';

-- 5501 — Phân loại dữ liệu quan trọng
UPDATE public.lessons
SET content = $md5501$
# 1. Nhóm dữ liệu cần bảo vệ cao

- Dữ liệu định danh: CCCD/CMND, hộ chiếu
- Dữ liệu tài chính: số tài khoản, lịch sử giao dịch
- Dữ liệu y tế, học tập, thông tin gia đình

# 2. Phân loại để bảo vệ đúng mức

- **Công khai:** có thể chia sẻ rộng rãi
- **Nội bộ:** chỉ chia sẻ trong nhóm liên quan
- **Nhạy cảm:** giới hạn người truy cập tối đa

# 3. Nguyên tắc xử lý dữ liệu cá nhân

- Chỉ lưu những gì thật sự cần thiết
- Đặt mật khẩu hoặc mã hóa tệp quan trọng
- Không gửi dữ liệu nhạy cảm qua kênh không tin cậy

# 4. Khi chia sẻ dữ liệu

- Kiểm tra đúng người nhận
- Giới hạn thời gian truy cập nếu có thể
- Thu hồi quyền truy cập sau khi hoàn tất
$md5501$
WHERE id = '00000000-0000-0000-0000-000000005501';

-- 5502 — Sao lưu và khôi phục dữ liệu
UPDATE public.lessons
SET content = $md5502$
# 1. Vì sao cần sao lưu?

Sao lưu giúp giảm mất mát dữ liệu khi thiết bị hỏng, nhiễm mã độc hoặc bị xóa nhầm.

# 2. Quy tắc sao lưu 3-2-1

- 3 bản dữ liệu (1 bản chính + 2 bản sao)
- 2 loại thiết bị lưu trữ khác nhau
- 1 bản để ở vị trí tách biệt (cloud/ổ cứng khác địa điểm)

# 3. Quy trình sao lưu hiệu quả

- Lập lịch sao lưu định kỳ (hàng tuần/tháng)
- Kiểm tra trạng thái sao lưu sau mỗi lần thực hiện
- Ghi rõ phiên bản và thời gian sao lưu

# 4. Kiểm tra khôi phục

- Định kỳ thử khôi phục dữ liệu
- Xác nhận file mở được và không bị lỗi
- Cập nhật quy trình nếu phát hiện điểm yếu

# 5. Bảo vệ bản sao lưu

- Đặt mật khẩu/mã hóa bản backup
- Hạn chế quyền truy cập bản sao
- Không để bản sao lưu công khai
$md5502$
WHERE id = '00000000-0000-0000-0000-000000005502';
