# Tổng quan các file SQL trong thư mục supabase/

## 📋 File mới cho Cyber Safety Training Game

### ✅ Bắt buộc phải chạy
1. `cyber_safety_schema.sql`
   - Tạo bảng: `profiles`, `categories`, `lessons`, `quizzes`, `user_progress`
   - Enable RLS + policies cho game flow
   - Trigger tự động tạo row `profiles` khi user đăng ký

### 🔥 Khuyến nghị
2. `seed_cyber_safety_data.sql`
   - Seed data mẫu để bạn test UI ngay (categories/lessons/quizzes)

### 📖 Documentation
3. `README_CYBER_SAFETY.md`
   - Hướng dẫn setup chi tiết + checklist

---
## ✅ Checklist sau khi setup
1. Run `supabase/cyber_safety_schema.sql` trong Supabase SQL Editor
2. Run `supabase/seed_cyber_safety_data.sql` (recommended)
3. Cập nhật `.env` với `EXPO_PUBLIC_SUPABASE_URL` và `EXPO_PUBLIC_SUPABASE_ANON_KEY`
4. (Nếu dùng Supabase CLI) Gen lại `src/types/database.types.ts`
5. Test end-to-end: sign up → chọn username/avatar → làm quiz → mở `Bảng xếp hạng`

