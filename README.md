# RecruitFlow Cloud Starter

## Cấu hình đã chốt
- Dự kiến 10–20 tài khoản.
- Tất cả tài khoản có cùng quyền Admin.
- Ứng viên đăng ký qua QR; Admin đăng nhập để xem và cập nhật trạng thái.
- Cơ sở dữ liệu tập trung: Supabase PostgreSQL.

## Bước triển khai
1. Tạo project tại https://supabase.com.
2. Mở SQL Editor, chạy toàn bộ `supabase/schema.sql`.
3. Trong Authentication > Providers, bật Email; tắt public sign-ups.
4. Trong Authentication > Users, tạo/invite từng admin. Không chia sẻ chung một tài khoản.
5. Project URL và Publishable key đã được điền sẵn trong `index.html` theo thông tin ông cung cấp.
6. Mở `index.html` sau khi chạy SQL để thử đăng nhập.
7. Đưa toàn bộ thư mục lên hosting tĩnh có HTTPS (ví dụ Netlify, Vercel hoặc Cloudflare Pages). Sau khi có domain HTTPS, QR sẽ trỏ tới `?apply=1`.

## Lưu ý bảo mật quan trọng
- Chỉ dùng Publishable/anon key ở trình duyệt. Tuyệt đối không đưa `service_role` key vào HTML/JS.
- RLS trong schema cho phép khách công khai INSERT hồ sơ từ QR; chỉ tài khoản đã đăng nhập mới được SELECT/UPDATE/DELETE.
- Tất cả người dùng đã được tạo trong Supabase Auth đều có quyền Admin như yêu cầu. Chỉ cấp tài khoản cho người được phép.
- Bản starter chưa có xác minh OTP điện thoại, chống spam/rate limit, nhật ký thay đổi, nhập tin Zalo tự động, phân quyền theo chi nhánh hoặc quy trình duyệt.
- Không nhập CCCD hoặc dữ liệu nhạy cảm không cần thiết ở giai đoạn này.
- Để chạy thật, cần chủ dự án Supabase và hosting do ông/công ty sở hữu; tôi không thể tự tạo tài khoản hoặc triển khai vào tài khoản cloud thay ông khi chưa có quyền truy cập.

## Thử nghiệm
- Truy cập `index.html` lần đầu để nhập Supabase Project URL và Publishable/anon key.
- Đăng nhập bằng email/password đã tạo trong Supabase.
- Trên trang công khai, mở `https://ten-mien-cua-ong/?apply=1` để thử form.
