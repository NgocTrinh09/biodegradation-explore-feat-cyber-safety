-- ===================================
-- SEED DATA: CYBER SAFETY TRAINING GAME (VI)
-- ===================================

-- Clean old seed data (keep auth/profiles)
delete from public.user_progress;
delete from public.quizzes;
delete from public.lessons;
delete from public.categories;

-- 5 chu de lon
insert into public.categories (id, name, image_url)
values
  ('00000000-0000-0000-0000-00000000c101', 'An toàn tài khoản', null),
  ('00000000-0000-0000-0000-00000000c102', 'Nhận diện lừa đảo', null),
  ('00000000-0000-0000-0000-00000000c103', 'Quyền riêng tư trên mạng xã hội', null),
  ('00000000-0000-0000-0000-00000000c104', 'An toàn khi dùng Wi-Fi công cộng', null),
  ('00000000-0000-0000-0000-00000000c105', 'Bảo vệ dữ liệu cá nhân', null)
on conflict (id) do nothing;

-- Chu de con (lessons) + noi dung + hint + image_url (ban co the cap nhat sau)
insert into public.lessons (id, category_id, title, summary, content, hint, image_url)
values
  -- C101: An toan tai khoan
  (
    '00000000-0000-0000-0000-000000001101',
    '00000000-0000-0000-0000-00000000c101',
    'Cách đặt mật khẩu mạnh',
    'Tạo mật khẩu khó đoán và dễ nhớ cho chính bạn.',
    '# 1. Mật khẩu mạnh là gì?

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
- **Ưu tiên** dùng trình quản lý mật khẩu',
    '• Dùng mật khẩu dài và phức tạp
• Không dùng thông tin cá nhân
• Không dùng chung mật khẩu
• Bật xác thực 2 lớp',
    null
  ),
  (
    '00000000-0000-0000-0000-000000001102',
    '00000000-0000-0000-0000-00000000c101',
    'Bật xác thực 2 lớp (2FA)',
    'Thêm một lớp bảo vệ ngoài mật khẩu.',
    '# 1. Xác thực 2 lớp (2FA) là gì?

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
- Không tắt 2FA khi chưa có lý do cần thiết',
    '• 2FA giúp giảm rủi ro lộ mật khẩu
• Không đưa OTP cho người khác
• Lưu mã dự phòng để tránh mất tài khoản',
    null
  ),

  -- C102: Nhan dien lua dao
  (
    '00000000-0000-0000-0000-000000002201',
    '00000000-0000-0000-0000-00000000c102',
    'Dấu hiệu email giả mạo',
    'Nhận biết các dấu hiệu bất thường trong email.',
    '# 1. Dấu hiệu thường gặp của email giả mạo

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

Không nhấp link và không tải file đính kèm nếu chưa xác minh người gửi.',
    '• Kiểm tra người gửi và tên miền
• Cảnh giác nội dung khẩn cấp bất thường
• Di chuột kiểm tra link trước khi bấm',
    null
  ),
  (
    '00000000-0000-0000-0000-000000002202',
    '00000000-0000-0000-0000-00000000c102',
    'Xử lý khi nghi ngờ lừa đảo',
    'Các bước phản ứng đúng để giảm thiệt hại.',
    '# 1. Bước 1: Dừng lại ngay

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
- Cảnh báo bạn bè/người thân nếu có khả năng lan rộng',
    '• Không hoảng loạn, dừng thao tác
• Báo cáo ngay cho kênh chính thức
• Đổi mật khẩu nếu đã lỡ nhập',
    null
  ),

  -- C103: Quyen rieng tu mang xa hoi
  (
    '00000000-0000-0000-0000-000000003301',
    '00000000-0000-0000-0000-00000000c103',
    'Thiết lập quyền riêng tư',
    'Giới hạn ai có thể xem và tương tác với bạn.',
    '# 1. Vì sao cần thiết lập quyền riêng tư?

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
- Chỉ kết bạn với người bạn thực sự biết',
    '• Ưu tiên quyền riêng tư mặc định
• Tắt chia sẻ vị trí công khai
• Thu hồi app bên thứ ba không dùng',
    null
  ),
  (
    '00000000-0000-0000-0000-000000003302',
    '00000000-0000-0000-0000-00000000c103',
    'Nhận biết rò rỉ thông tin cá nhân',
    'Nhận ra dữ liệu nhạy cảm không nên đăng công khai.',
    '# 1. Dữ liệu cá nhân nhạy cảm gồm gì?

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
- Thiết lập lại phạm vi người xem nếu cần',
    '• Dữ liệu nhạy cảm gồm giấy tờ, địa chỉ, số điện thoại
• Ảnh chụp màn hình cũng có thể lộ thông tin
• Xóa/ẩn bài đăng cũ nếu cần',
    null
  ),

  -- C104: Wi-Fi cong cong
  (
    '00000000-0000-0000-0000-000000004401',
    '00000000-0000-0000-0000-00000000c104',
    'Rủi ro khi dùng Wi-Fi công cộng',
    'Hiểu nguy cơ nghe lén và giả mạo điểm phát sóng.',
    '# 1. Wi-Fi công cộng có rủi ro gì?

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
- Ngắt kết nối ngay khi dùng xong',
    '• Wi-Fi miễn phí không luôn an toàn
• Cẩn thận điểm phát sóng giả mạo
• Tránh giao dịch nhạy cảm trên Wi-Fi lạ',
    null
  ),
  (
    '00000000-0000-0000-0000-000000004402',
    '00000000-0000-0000-0000-00000000c104',
    'Thực hành an toàn khi kết nối',
    'Các bước giảm rủi ro khi buộc phải dùng Wi-Fi công cộng.',
    '# 1. Trước khi kết nối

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

Nếu có thể, dùng 4G/5G cá nhân thay vì Wi-Fi công cộng cho tác vụ quan trọng.',
    '• Dùng VPN khi có thể
• Chỉ mở trang HTTPS
• Tắt auto-connect để tránh kết nối nhầm',
    null
  ),

  -- C105: Bao ve du lieu ca nhan
  (
    '00000000-0000-0000-0000-000000005501',
    '00000000-0000-0000-0000-00000000c105',
    'Phân loại dữ liệu quan trọng',
    'Biết dữ liệu nào cần bảo vệ ở mức cao.',
    '# 1. Nhóm dữ liệu cần bảo vệ cao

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
- Thu hồi quyền truy cập sau khi hoàn tất',
    '• Ưu tiên bảo vệ dữ liệu giấy tờ và tài chính
• Chỉ chia sẻ theo nguyên tắc cần biết
• Mã hóa/tạo mật khẩu cho file quan trọng',
    null
  ),
  (
    '00000000-0000-0000-0000-000000005502',
    '00000000-0000-0000-0000-00000000c105',
    'Sao lưu và khôi phục dữ liệu',
    'Giảm mất mát dữ liệu khi gặp sự cố.',
    '# 1. Vì sao cần sao lưu?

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
- Không để bản sao lưu công khai',
    '• Sao lưu định kỳ quan trọng hơn sao lưu ngẫu hứng
• Luôn kiểm tra khả năng khôi phục
• Bản backup cũng cần được bảo vệ',
    null
  )
on conflict (id) do nothing;

-- Quiz: moi chu de con 4 cau
insert into public.quizzes (id, lesson_id, question, options, correct_index, question_index, hint)
values
  -- 1101
  ('00000000-0000-0000-0000-000000011011','00000000-0000-0000-0000-000000001101','Mật khẩu nào mạnh nhất?',array['123456','password','MyDog2024!','abc123'],2,1,'Ưu tiên mật khẩu dài, có ký tự đặc biệt'),
  ('00000000-0000-0000-0000-000000011012','00000000-0000-0000-0000-000000001101','Nên dùng mật khẩu giữa các tài khoản như thế nào?',array['Dùng chung cho dễ nhớ','Mỗi tài khoản một mật khẩu','Chỉ đổi khi bị hack','Gửi bạn bè giữ hộ'],1,2,'Không dùng lại mật khẩu giữa nhiều dịch vụ'),
  ('00000000-0000-0000-0000-000000011013','00000000-0000-0000-0000-000000001101','Thông tin nào KHÔNG nên dùng trong mật khẩu?',array['Ký tự đặc biệt','Tên và ngày sinh','Cụm từ dài','Số ngẫu nhiên'],1,3,'Thông tin cá nhân dễ bị đoán'),
  ('00000000-0000-0000-0000-000000011014','00000000-0000-0000-0000-000000001101','Công cụ nào giúp lưu mật khẩu an toàn?',array['Notepad công khai','Trình quản lý mật khẩu','Ảnh chụp màn hình','Nhắn tin cho bạn'],1,4,'Password manager là lựa chọn tốt'),

  -- 1102
  ('00000000-0000-0000-0000-000000011021','00000000-0000-0000-0000-000000001102','2FA là gì?',array['Đổi mật khẩu mỗi ngày','Xác thực thêm một lớp','Chỉ cần email là đủ','Tắt bảo mật'],1,1,'Là lớp xác thực thứ hai ngoài mật khẩu'),
  ('00000000-0000-0000-0000-000000011022','00000000-0000-0000-0000-000000001102','Bạn nhận được OTP qua tin nhắn lạ, nên làm gì?',array['Gửi ngay cho người hỏi','Không chia sẻ OTP','Đăng lên mạng xã hội','Lưu vào ghi chú công khai'],1,2,'OTP là thông tin bí mật'),
  ('00000000-0000-0000-0000-000000011023','00000000-0000-0000-0000-000000001102','Lợi ích chính của 2FA?',array['Đăng nhập nhanh hơn','Tăng bảo vệ khi lộ mật khẩu','Không cần mật khẩu nữa','Ẩn email'],1,3,'2FA giảm rủi ro tài khoản bị chiếm'),
  ('00000000-0000-0000-0000-000000011024','00000000-0000-0000-0000-000000001102','Nên lưu mã dự phòng ở đâu?',array['Bình luận công khai','Nơi an toàn riêng tư','Gửi nhóm chat','Không cần lưu'],1,4,'Mã dự phòng giúp khôi phục tài khoản'),

  -- 2201
  ('00000000-0000-0000-0000-000000022011','00000000-0000-0000-0000-000000002201','Dấu hiệu nào là email lừa đảo?',array['Tên miền chuẩn','Nội dung đe dọa khẩn cấp','Không có link','Đúng ngữ cảnh bạn yêu cầu'],1,1,'Chiêu trò khẩn cấp rất phổ biến'),
  ('00000000-0000-0000-0000-000000022012','00000000-0000-0000-0000-000000002201','Trước khi bấm link, bạn nên?',array['Bấm ngay','Di chuột xem URL thật','Chuyển tiếp mọi người','Tắt cảnh báo trình duyệt'],1,2,'Luôn kiểm tra URL đích'),
  ('00000000-0000-0000-0000-000000022013','00000000-0000-0000-0000-000000002201','File đính kèm lạ nên xử lý thế nào?',array['Mở thử','Xác minh người gửi trước','Tải về rồi quét sau','Đăng công khai'],1,3,'Không mở file khi chưa xác minh'),
  ('00000000-0000-0000-0000-000000022014','00000000-0000-0000-0000-000000002201','Tên miền kiểu paypaI.com (chữ I) là gì?',array['Tên miền chính thức','Giả mạo kiểu gần giống','Tên miền nội bộ','Tên miền phụ an toàn'],1,4,'Cẩn thận kỹ thuật typosquatting'),

  -- 2202
  ('00000000-0000-0000-0000-000000022021','00000000-0000-0000-0000-000000002202','Nghi ngờ lừa đảo, bước đầu tiên là?',array['Tiếp tục nhập thông tin','Dừng tương tác ngay','Chuyển tiền thử','Bỏ qua cảnh báo'],1,1,'Dừng thao tác để tránh thiệt hại'),
  ('00000000-0000-0000-0000-000000022022','00000000-0000-0000-0000-000000002202','Sau khi lỡ nhập mật khẩu vào trang lạ?',array['Không làm gì','Đổi mật khẩu ngay','Đợi 1 tuần','Tắt 2FA'],1,2,'Đổi mật khẩu và kiểm tra đăng nhập lạ'),
  ('00000000-0000-0000-0000-000000022023','00000000-0000-0000-0000-000000002202','Nên báo cáo cho ai?',array['Kênh hỗ trợ chính thức/IT','Bạn bè','Người lạ','Không cần báo cáo'],0,3,'Báo cáo giúp ngăn người khác bị lừa'),
  ('00000000-0000-0000-0000-000000022024','00000000-0000-0000-0000-000000002202','Hành động tăng bảo vệ sau sự cố?',array['Tắt cảnh báo bảo mật','Bật 2FA','Dùng lại mật khẩu cũ','Chia sẻ tài khoản'],1,4,'Bật 2FA để tăng an toàn'),

  -- 3301
  ('00000000-0000-0000-0000-000000033011','00000000-0000-0000-0000-000000003301','Thiết lập nào giúp hạn chế người lạ xem bài?',array['Công khai mọi thứ','Chế độ riêng tư','Đăng nhiều hơn','Bật định vị'],1,1,'Giới hạn phạm vi hiển thị bài đăng'),
  ('00000000-0000-0000-0000-000000033012','00000000-0000-0000-0000-000000003301','Nên làm gì với app bên thứ ba không dùng?',array['Giữ nguyên','Thu hồi quyền truy cập','Cho thêm quyền','Chia sẻ tài khoản'],1,2,'Giảm bề mặt rò rỉ dữ liệu'),
  ('00000000-0000-0000-0000-000000033013','00000000-0000-0000-0000-000000003301','Chia sẻ vị trí công khai có thể gây?',array['An toàn hơn','Rủi ro theo dõi','Tăng tốc mạng','Không ảnh hưởng'],1,3,'Vị trí công khai có thể bị lợi dụng'),
  ('00000000-0000-0000-0000-000000033014','00000000-0000-0000-0000-000000003301','Nên kiểm tra quyền riêng tư bao lâu một lần?',array['Không cần kiểm tra','Định kỳ','Chỉ khi bị hack','Mỗi 10 năm'],1,4,'Nền tảng thường đổi chính sách'),

  -- 3302
  ('00000000-0000-0000-0000-000000033021','00000000-0000-0000-0000-000000003302','Thông tin nào nhạy cảm nhất?',array['Meme vui','CCCD/giấy tờ tùy thân','Ảnh đồ ăn','Tên thú cưng'],1,1,'Giấy tờ cá nhân rất dễ bị lạm dụng'),
  ('00000000-0000-0000-0000-000000033022','00000000-0000-0000-0000-000000003302','Khi đăng ảnh chụp màn hình, nên?',array['Đăng nguyên bản','Che thông tin nhạy cảm','Tag thật nhiều người','Bỏ qua kiểm tra'],1,2,'Ảnh có thể chứa email, số điện thoại'),
  ('00000000-0000-0000-0000-000000033023','00000000-0000-0000-0000-000000003302','Câu đố thu thập “tên mẹ bạn” có thể?',array['Vô hại hoàn toàn','Dùng để khai thác câu hỏi bảo mật','Giúp tăng bảo mật','Không ai dùng'],1,3,'Đây là dữ liệu phục vụ social engineering'),
  ('00000000-0000-0000-0000-000000033024','00000000-0000-0000-0000-000000003302','Bài đăng cũ chứa dữ liệu nhạy cảm nên?',array['Giữ nguyên','Ẩn hoặc xóa','Chia sẻ lại','Ghim lên đầu trang'],1,4,'Giảm dấu vết số không cần thiết'),

  -- 4401
  ('00000000-0000-0000-0000-000000044011','00000000-0000-0000-0000-000000004401','Rủi ro chính của Wi-Fi công cộng?',array['Tăng tốc độ mạng','Nghe lén dữ liệu','Tự động mã hóa mạnh','Không có rủi ro'],1,1,'Mạng mở dễ bị chặn bắt lưu lượng'),
  ('00000000-0000-0000-0000-000000044012','00000000-0000-0000-0000-000000004401','Điểm phát sóng giả thường?',array['Tên hoàn toàn khác','Tên giống quán/cửa hàng','Không có internet','Bắt buộc mật khẩu mạnh'],1,2,'Hãy xác minh tên Wi-Fi với nhân viên'),
  ('00000000-0000-0000-0000-000000044013','00000000-0000-0000-0000-000000004401','Trên Wi-Fi lạ, bạn nên tránh?',array['Đọc tin tức','Đăng nhập ngân hàng','Mở bản đồ','Xem thời tiết'],1,3,'Tránh thao tác tài chính quan trọng'),
  ('00000000-0000-0000-0000-000000044014','00000000-0000-0000-0000-000000004401','Hành động đúng trước khi kết nối?',array['Kết nối bất kỳ mạng nào','Xác minh SSID chính thức','Tắt tất cả bảo mật','Chia sẻ hotspot cá nhân'],1,4,'Kiểm tra tên mạng đúng là bước cơ bản'),

  -- 4402
  ('00000000-0000-0000-0000-000000044021','00000000-0000-0000-0000-000000004402','Công cụ giúp bảo vệ trên Wi-Fi công cộng?',array['VPN uy tín','App lạ miễn phí','Tắt cập nhật bảo mật','Dùng mật khẩu 123456'],0,1,'VPN giúp mã hóa lưu lượng'),
  ('00000000-0000-0000-0000-000000044022','00000000-0000-0000-0000-000000004402','Website an toàn nên có tiền tố?',array['ftp://','http://','https://','file://'],2,2,'HTTPS giúp mã hóa kết nối'),
  ('00000000-0000-0000-0000-000000044023','00000000-0000-0000-0000-000000004402','Sau khi dùng Wi-Fi công cộng xong, nên?',array['Giữ auto-connect','Quên mạng đã kết nối','Lưu mật khẩu công khai','Chia sẻ cho người lạ'],1,3,'Tránh tự nối lại vào mạng rủi ro'),
  ('00000000-0000-0000-0000-000000044024','00000000-0000-0000-0000-000000004402','Nên tắt gì khi không dùng?',array['Bluetooth/Wi-Fi auto','Mật khẩu máy','Khóa màn hình','2FA'],0,4,'Giảm bề mặt tấn công không cần thiết'),

  -- 5501
  ('00000000-0000-0000-0000-000000055011','00000000-0000-0000-0000-000000005501','Dữ liệu nào cần bảo vệ cao?',array['Sticker','Thông tin tài chính cá nhân','Ảnh phong cảnh','Tên game'],1,1,'Tài chính và giấy tờ là dữ liệu nhạy cảm'),
  ('00000000-0000-0000-0000-000000055012','00000000-0000-0000-0000-000000005501','Nguyên tắc chia sẻ dữ liệu đúng?',array['Ai hỏi cũng chia sẻ','Chỉ chia sẻ khi cần và đúng người','Đăng công khai cho tiện','Gửi qua link mở'],1,2,'Áp dụng nguyên tắc "cần biết"'),
  ('00000000-0000-0000-0000-000000055013','00000000-0000-0000-0000-000000005501','Với file nhạy cảm, nên?',array['Lưu không mật khẩu','Đặt mật khẩu/mã hóa','Gửi nhóm chat','Để desktop công khai'],1,3,'Bảo vệ file ngay cả khi bị lộ thiết bị'),
  ('00000000-0000-0000-0000-000000055014','00000000-0000-0000-0000-000000005501','Thiết bị công cộng phù hợp để?',array['Lưu dữ liệu nhạy cảm','Truy cập tạm nội dung công khai','Lưu ảnh giấy tờ','Đăng nhập email chính'],1,4,'Tránh lưu dữ liệu nhạy cảm trên thiết bị lạ'),

  -- 5502
  ('00000000-0000-0000-0000-000000055021','00000000-0000-0000-0000-000000005502','Quy tắc sao lưu 3-2-1 nghĩa là?',array['3 tài khoản, 2 mật khẩu, 1 OTP','3 bản sao, 2 loại lưu trữ, 1 bản ngoài','3 máy chủ nội bộ','3 lần đổi mật khẩu'],1,1,'3-2-1 là chuẩn phổ biến để giảm mất dữ liệu'),
  ('00000000-0000-0000-0000-000000055022','00000000-0000-0000-0000-000000005502','Vì sao cần kiểm tra khôi phục?',array['Cho vui','Đảm bảo backup dùng được khi cần','Không cần thiết','Tăng dung lượng'],1,2,'Backup lỗi thì không cứu được dữ liệu'),
  ('00000000-0000-0000-0000-000000055023','00000000-0000-0000-0000-000000005502','Bản sao lưu nên được?',array['Để công khai','Mã hóa hoặc đặt mật khẩu','Chia sẻ mạng xã hội','Không cần bảo vệ'],1,3,'Backup cũng là dữ liệu quan trọng'),
  ('00000000-0000-0000-0000-000000055024','00000000-0000-0000-0000-000000005502','Sao lưu định kỳ giúp?',array['Tăng rủi ro mất dữ liệu','Giảm mất mát khi sự cố','Làm máy chậm mãi mãi','Không lợi ích'],1,4,'Sao lưu định kỳ giảm thiệt hại khi lỗi/hack')
on conflict (id) do nothing;

