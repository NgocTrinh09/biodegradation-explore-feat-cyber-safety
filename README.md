# Cyber Safety Training Game 🛡️

Ứng dụng di động cung cấp các bài học và trò chơi tương tác nhằm nâng cao nhận thức và kỹ năng an toàn thông tin (Cybersecurity) cho người dùng. Người chơi có thể học qua các bài học trực quan và kiểm tra kiến thức thông qua hệ thống Quiz hấp dẫn.

---

## 🚀 Tính năng chính

- **📚 Thư viện bài học**: Các danh mục đa dạng như An toàn tài khoản, Nhận diện lừa đảo, Quyền riêng tư MXH, Bảo vệ dữ liệu cá nhân...
- **🎮 Hệ thống Quiz**: Chơi game trả lời câu hỏi để củng cố kiến thức và tích lũy điểm số.
- **✨ Gamification**: Tích lũy sao (Star Points) qua các bài học và trò chơi để theo dõi tiến độ.
- **📊 Review & History**: Xem lại kết quả quiz, giải thích đáp án và lịch sử tham gia.
- **👤 Quản lý hồ sơ**: Cập nhật thông tin cá nhân, quản lý tài khoản và mật khẩu an toàn.
- **🖼️ UI/UX Hiện đại**: Thiết kế theo phong cách Cyberpunk/Modern với các hiệu ứng chuyển cảnh mượt mà và hỗ trợ cử chỉ (swipe cards).

---

## 📋 Công nghệ

| Công nghệ          | Phiên bản | Mô tả                                          |
| ------------------ | --------- | ---------------------------------------------- |
| **React Native**   | 0.79.x    | Framework phát triển ứng dụng di động          |
| **Expo**           | SDK 53    | Platform và toolchain cho React Native         |
| **TypeScript**     | 5.8.x     | Ngôn ngữ lập trình chính                       |
| **Supabase**       | ^2.90     | Backend-as-a-Service (Database, Auth, Storage) |
| **TanStack Query** | v5        | Quản lý state và đồng bộ dữ liệu server        |
| **NativeWind**     | v4        | Tailwind CSS cho React Native                  |
| **Zustand**        | v5        | Quản lý state global đơn giản                  |
| **Expo Router**    | v5        | Hệ thống routing dựa trên file hệ thống        |

---

## 🛠️ Yêu cầu hệ thống

- **Node.js**: 20.x LTS trở lên
- **npm** hoặc **yarn**
- **Expo Go**: Tải trên iOS/Android để preview nhanh
- **Supabase Account**: Dùng để kết nối DB và Auth

---

## 📦 Cài đặt

### 1. Clone repository

```bash
git clone <repository-url> cyber-safety-game
cd cyber-safety-game
```

### 2. Cài đặt dependencies

```bash
npm install
# hoặc
yarn install
```

### 3. Cấu hình môi trường (`.env`)

Tạo file `.env` tại thư mục gốc và cung cấp các thông tin từ Supabase:

```env
EXPO_PUBLIC_SUPABASE_URL=your_project_url
EXPO_PUBLIC_SUPABASE_ANON_KEY=your_anon_key
```

---

## ▶️ Chạy ứng dụng

```bash
# Bắt đầu server Expo
npx expo start

# Sau đó quét QR code bằng ứng dụng Expo Go trên điện thoại
# Hoặc nhấn 'i' cho iOS simulator, 'a' cho Android emulator
```

---

## 🏗️ Cấu trúc dự án

```
biodegradation-explore/ (Root)
├── src/
│   ├── app/                      # Expo Router (Navigation)
│   │   ├── (auth)/              # Đăng nhập, Đăng ký, Quên mật khẩu
│   │   ├── (tabs)/              # Tabs chính: Home, Story (Rank), User
│   │   └── (screens)/           # Các màn hình chức năng: Quiz, Lessons, Profile...
│   ├── modules/                 # Business logic chia theo module (Auth, Profile Setup)
│   ├── components/              # Các UI components dùng chung
│   ├── services/                # API calls & Service logic (Supabase)
│   ├── hooks/                   # Custom React hooks
│   ├── context/                 # Auth context provider
│   ├── utils/                   # Helper functions (Avatar URL, Data format)
│   └── constants/               # Colors, Configs, Theme
├── assets/                      # Fonts, Lottie, Icons, Systems images
└── supabase/                    # Các file SQL schema và seed data
```

---

## 📝 SQL Schema Highlights

Để ứng dụng hoạt động chính xác trên Supabase, cần đảm bảo các bảng sau:

- `categories`: Các danh mục an toàn thông tin (An toàn tài khoản, Lừa đảo...).
- `lessons`: Bài học chi tiết cho từng danh mục.
- `quizzes`: Các bộ câu hỏi quiz.
- `questions`: Chi tiết câu hỏi và đáp án.
- `user_quizzes`: Lưu kết quả người dùng đã trả lời.
- `profiles`: Thông tin người chơi và tổng điểm tích lũy.

---

## 🤝 Contributing & License

Sản phẩm được phát triển nhằm mục đích giáo dục cộng đồng về an toàn mạng. Mọi đóng góp vui lòng tạo Pull Request.

**License**: MIT
**Developer**: TNtuandev
