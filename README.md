
# App Gia Phả (`App_GiaPha`)

Ứng dụng Android quản lý cây gia phả dòng họ bằng tiếng Việt, chạy trên nền tảng **Supabase** (PostgreSQL, Supabase Auth, Supabase Storage).

## 1. Kiến trúc hệ thống trong gói nộp

Hệ thống được đóng gói chung trong một dự án Android duy nhất (không tách riêng 2 app người dùng và admin), kèm các tệp SQL cơ sở dữ liệu:

* **Ứng dụng người dùng & Quản trị hệ thống (chung 1 project Android):**

  * Sau khi đăng nhập, ứng dụng tự động phân luồng theo loại tài khoản (`loai_tai_khoan`) trả về từ Supabase:

    * **Người dùng (`Thuong`):** vào `SpaceListActivity` — quản lý không gian gia phả, cây gia phả nhiều thế hệ (`BoCucCay`), hồ sơ thành viên ("Ô"), quan hệ cha/mẹ–con, hôn nhân, tiểu sử, bình luận, thành tựu, ảnh đại diện, mời thành viên và phân quyền trong không gian (`Admin`, `QuanLy`, `ThanhVien`, `ThanhVienHo`, `KhachTam`).

    * **Quản trị hệ thống (`AdminApp`):** vào `AdminHomeActivity` (`ui/admin/`) — quản lý danh sách tài khoản toàn hệ thống (cấm/gỡ cấm), lọc và xem chi tiết mọi không gian, xem cây gia phả ở chế độ chỉ đọc và xóa không gian vi phạm.

* **Cơ sở dữ liệu SQL (2 nhóm tệp đi kèm):**

  * **SQL Server (SSMS):** gồm tệp tạo lược đồ 12 bảng (`GiaPha_SQL_v3.sql`) và tệp dữ liệu mẫu (`GiaPha_DuLieuMau.sql`) để tham khảo thiết kế CSDL quan hệ thuần.

  * **Supabase (PostgreSQL):** gồm tệp lược đồ PostgreSQL có bật Row Level Security (`GiaPha_PostgreSQL.sql`) và tệp dữ liệu mẫu (`GiaPha_DuLieuMau_PostgreSQL.sql`); các hàm RPC `SECURITY DEFINER`, OTP giả lập và chính sách Storage (`avatars`) đã được triển khai sẵn trên project Supabase của hệ thống.

## 2. Công nghệ sử dụng

* **Android / Kotlin:** Kotlin `2.2.10`, Android XML + ViewBinding, Material Components (`minSdk 26`, `targetSdk 37`, Java `11`).

* **Backend (BaaS):** Supabase (`supabase-kt 3.2.6` — `auth-kt`, `postgrest-kt`, `storage-kt`), Ktor OkHttp `3.3.1`, `kotlinx-serialization-json 1.9.0`.

* **Cơ sở dữ liệu & Bảo mật:** PostgreSQL + RLS + RPC `SECURITY DEFINER` + Supabase Storage bucket riêng tư (`avatars`).

## 3. Cấu trúc thư mục mã nguồn chính

```
app/src/main/java/com/example/my_app_giapha/
├── GiaPhaApp.kt              # Khởi tạo Supabase và theo dõi phiên đăng nhập 7 ngày
├── MainActivity.kt           # Điểm vào, khôi phục phiên và điều hướng theo vai trò
├── model/                    # Các mô hình dữ liệu và enum ánh xạ CSDL
├── data/
│   ├── KhoDuLieu.kt          # Giao diện kho dữ liệu bất đồng bộ (suspend)
│   ├── KieuDuLieu.kt         # Các kiểu dữ liệu trao đổi giữa UI và kho
│   ├── Kq.kt                 # Lớp kết quả Ok / Loi và mã lỗi LoiApp
│   ├── DichVu.kt             # Cung cấp SupabaseKho dùng chung
│   └── supabase/             # Tầng kết nối Supabase Auth, Postgrest, Storage
├── tree/                     # Bộ tính bố cục cây (BoCucCay), vẽ cây, xưng hô
└── ui/
    ├── auth/                 # Đăng nhập, đăng ký, OTP giả lập
    ├── space/                # Danh sách, tạo/tham gia không gian, thành viên, cài đặt
    ├── tree/                 # Màn hình cây gia phả, lọc số đời, tra cứu cách gọi
    ├── person/               # Chi tiết Ô, quan hệ cha/mẹ, hôn nhân, tiểu sử, thành tựu, ảnh
    ├── profile/              # Hồ sơ cá nhân
    ├── admin/                # Giao diện quản trị toàn hệ thống (AdminApp)
    └── common/               # Thành phần giao diện và tiện ích dùng chung


```

## 4. Hướng dẫn cài đặt và chạy từ Android Studio

1. Giải nén file zip mã nguồn và mở thư mục dự án bằng **Android Studio**.

2. Mở file `local.properties` ở thư mục gốc dự án (giữ nguyên dòng `sdk.dir=...` do Android Studio tự tạo) và thêm 2 dòng cấu hình kết nối Supabase của hệ thống:

   ```
   supabase.url=https://veniixsdzippfysbbpzp.supabase.co
   supabase.publishableKey=sb_publishable_rM5rHRJ89Vo9pj814aD5Jg_UsO80OXA
   
   
   ```

   > **Lưu ý bảo mật:** Hai thông số trên là URL dự án và khóa công khai `publishable` dành cho ứng dụng client (an toàn nhờ RLS đã bật trên toàn bộ bảng). Khóa `secret` / `service_role` và mật khẩu database không nằm trong mã nguồn.

3. Chờ **Gradle Sync** hoàn tất, chọn thiết bị thật hoặc máy ảo (API 26+) và bấm **Run**.

### Chạy unit test

```
./gradlew testDebugUnitTest


```

## 5. Tài khoản thử & lưu ý khi chấm

### Tài khoản thử mẫu

Ứng dụng sử dụng cơ chế **OTP SMS giả lập**: sau khi nhập SĐT và bấm gửi mã, hệ thống sẽ hiện hộp thoại tin nhắn chứa mã OTP 6 số ngay trên màn hình để nhập vào. Ngoài ra, 7 tài khoản thử dưới đây có mã OTP dự phòng cố định là **`123456`**:

| Số điện thoại | Vai trò / Trạng thái | Ghi chú kiểm thử | 
| ----- | ----- | ----- | 
| `0901000001` | **AdminApp** (Quản trị hệ thống) | Vào thẳng giao diện quản trị hệ thống (`ui/admin/`) | 
| `0905222444` | **Admin** không gian | Toàn quyền chỉnh sửa cây, thành viên, cài đặt không gian | 
| `0912111222` | **Quản lý** không gian | Sửa cây, tiểu sử, thành tựu, mời/gán Ô | 
| `0912345678` | **Thành viên** (4 không gian) | Xem cây, bình luận, tạo mã mời | 
| `0987654321` | **Thành viên hờ** | Chưa được gán Ô trong không gian | 
| `0933456789` | **Khách tạm** | Chỉ xem khi không gian mở công khai | 
| `0966777888` | **Tài khoản bị khóa** | Kiểm tra luồng chặn đăng nhập toàn hệ thống | 

### Lưu ý vận hành & giới hạn bản 1.0

* **Supabase gói Free:** Dự án Supabase có thể tự tạm dừng (`Paused`) nếu không có hoạt động trong 7 ngày liên tiếp. Nếu ứng dụng báo lỗi kết nối bất thường khi chấm, vui lòng báo sinh viên bấm **Resume project** trên Supabase Dashboard.

* **OTP giả lập:** Hộp thoại OTP giả lập được dùng thay SMS trả phí trong phạm vi đồ án (ai biết số điện thoại đều xem được mã).

* **Lọc số đời:** Trạng thái lọc số đời trên cây gia phả được lưu cục bộ trên thiết bị (`SharedPreferences`).