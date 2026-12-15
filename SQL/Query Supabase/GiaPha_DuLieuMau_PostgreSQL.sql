-- =====================================================================
-- GiaPha — DỮ LIỆU MẪU cho PostgreSQL (Supabase).
-- Chuyển từ GiaPha_DuLieuMau.sql (SQL Server). Chạy SAU GiaPha_PostgreSQL.sql, chạy MỘT LẦN.
-- Chạy trong Supabase Dashboard -> SQL Editor. Cả file nằm trong một giao dịch: lỗi ở đâu
-- thì không có dòng nào được ghi.
--
-- Khác bản SQL Server:
--   * Mọi ID vẫn được gán cứng; sau mỗi bảng có lệnh setval để dòng thêm mới không trùng ID.
--   * Giờ trong dữ liệu mẫu coi là giờ Việt Nam: ghi kèm "+07:00" (cột timestamptz).
--   * GETDATE() -> now(); DATEADD(MINUTE, n, GETDATE()) -> now() + interval 'n minutes'.
--   * Cột ma_xac_thuc và ma_code có giá trị theo GIỜ LÚC CHẠY, chỉ còn hạn khoảng 5 phút
--     (mã KT7H29QX, PH2Q7N4D, LE8V3J5H và OTP 482915). Cuối file có câu lệnh làm mới các mã này.
--   * tai_khoan.auth_uid để NULL: các tài khoản mẫu chưa có tài khoản Supabase Auth (làm ở NK1).
--
-- Muốn nạp lại từ đầu (xóa sạch dữ liệu mẫu), chạy khối này TRƯỚC:
--   TRUNCATE binh_luan, cuoc_doi, thanh_tuu, avatar, q_he_hon_nhan, quan_he_cha_me, ma_code,
--            than_vien_trong_k_gian, o_thanh_vien, khong_gian, ma_xac_thuc, tai_khoan
--            RESTART IDENTITY CASCADE;
-- =====================================================================

BEGIN;

-- 1. tai_khoan
INSERT INTO tai_khoan (id_tai_khoan, ten_hien_thi, sdt, email, mat_khau, loai_dang_nhap, trang_thai_tai_khoan, loai_tai_khoan, ngay_tao, lan_dang_nhap_cuoi) VALUES
(1, 'Nguyễn Thị Lan', '0905222444', 'lan.nguyen@gmail.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-02-28T09:10:00+07:00', '2026-10-26T20:05:00+07:00'),
(2, 'Nguyễn Văn Nam', '0912111222', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-01-15T10:00:00+07:00', '2026-10-20T07:30:00+07:00'),
(3, 'Nguyễn Minh Khôi', '0912345678', 'minhkhoi.nguyen@gmail.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-03-12T08:30:00+07:00', '2026-10-04T08:15:00+07:00'),
(4, 'Thảo Nguyễn', '0944321654', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2024-11-05T19:45:00+07:00', '2026-10-24T21:40:00+07:00'),
(5, 'Lê Thị Hạnh', '0977123456', 'hanh.le@gmail.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2024-11-18T07:55:00+07:00', '2026-10-26T18:20:00+07:00'),
(6, 'Trần Thị Mai', '0922888999', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2024-10-25T15:00:00+07:00', '2026-09-30T06:45:00+07:00'),
(7, 'Chú Bình', '0987654321', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-01-03T11:20:00+07:00', '2026-09-01T08:00:00+07:00'),
(8, 'Phạm Thị Hương', '0933456789', 'huong.pham@gmail.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2024-12-20T13:05:00+07:00', '2026-10-04T14:15:00+07:00'),
(9, 'Phan Thị Kim Anh', '0988111333', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-06-01T09:00:00+07:00', '2026-09-18T10:00:00+07:00'),
(10, 'Võ Văn Tâm', '0966777888', NULL, NULL, 'SDT_OTP', 'DaKhoa', 'Thuong', '2024-12-02T16:30:00+07:00', '2026-09-20T19:42:00+07:00'),
(11, 'Quản trị hệ thống', '0901000001', 'admin@giapha.app', NULL, 'SDT_OTP', 'HoatDong', 'AdminApp', '2024-12-01T08:00:00+07:00', '2026-10-25T09:00:00+07:00'),
(12, 'Lê Văn Hiếu', '0914555666', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-01-20T10:15:00+07:00', '2026-10-10T20:00:00+07:00'),
(13, 'Hồ Thị Thu', '0915666777', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-06-05T14:00:00+07:00', '2026-10-22T12:10:00+07:00'),
(14, 'Phan Đức Lộc', '0916777888', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2026-09-29T17:00:00+07:00', '2026-09-30T09:12:00+07:00'),
(15, 'Bình Mai', '0917888999', 'binh.mai@gmail.com', '$2b$10$9CtDjtlwUVMeFH10AsN9rehPnxHQBre1kqNonS8B0xWbkzstsBmT6', 'MatKhau', 'HoatDong', 'Thuong', '2025-06-28T08:40:00+07:00', '2026-10-15T19:30:00+07:00'),
(16, 'Đinh Công Minh', '0920100001', 'user01@example.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-01-01T08:00:00+07:00', '2026-07-01T09:00:00+07:00'),
(17, 'Bùi Thị Thanh Hà', '0920100038', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-06-04T09:11:00+07:00', '2026-08-03T10:07:00+07:00'),
(18, 'Hoàng Văn Long', '0920100075', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-11-07T10:22:00+07:00', '2026-09-05T11:14:00+07:00'),
(19, 'Dương Thị Mỹ Linh', '0920100112', 'user04@example.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-04-10T11:33:00+07:00', NULL),
(20, 'Lý Quốc Hưng', '0920100149', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-09-13T12:44:00+07:00', '2026-07-09T13:28:00+07:00'),
(21, 'Tô Ngọc Hân', '0920100186', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-02-16T13:55:00+07:00', '2026-08-11T14:35:00+07:00'),
(22, 'Huỳnh Gia Bảo', '0920100223', 'user07@example.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-07-19T14:06:00+07:00', '2026-09-13T15:42:00+07:00'),
(23, 'Mai Thanh Tùng', '0920100260', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-12-22T15:17:00+07:00', NULL),
(24, 'Cao Thị Bích Ngọc', '0920100297', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2025-05-25T16:28:00+07:00', '2026-07-17T17:56:00+07:00'),
(25, 'Đoàn Minh Trí', '0920100334', 'user10@example.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2026-10-01T17:39:00+07:00', '2026-08-19T09:03:00+07:00'),
(26, 'Trịnh Hải Yến', '0920100371', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2026-03-04T08:50:00+07:00', '2026-09-21T10:10:00+07:00'),
(27, 'Vương Đình Khoa', '0920100408', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2026-08-07T09:01:00+07:00', NULL),
(28, 'Lâm Thị Kiều Oanh', '0920100445', 'user13@example.com', NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2026-01-10T10:12:00+07:00', '2026-07-25T12:24:00+07:00'),
(29, 'Châu Anh Tuấn', '0920100482', NULL, NULL, 'SDT_OTP', 'HoatDong', 'Thuong', '2026-06-13T11:23:00+07:00', '2026-08-27T13:31:00+07:00'),
(30, 'Phùng Thế Vinh', '0920100519', NULL, NULL, 'SDT_OTP', 'DaKhoa', 'Thuong', '2026-11-16T12:34:00+07:00', '2026-09-02T14:38:00+07:00');
SELECT setval(pg_get_serial_sequence('tai_khoan', 'id_tai_khoan'), (SELECT max(id_tai_khoan) FROM tai_khoan));

-- 2. ma_xac_thuc
INSERT INTO ma_xac_thuc (id, sdt, ma, ngay_tao, het_han, da_su_dung) VALUES
(1, '0912345678', '482915', now(), now() + interval '5 minutes', false),
(2, '0905222444', '731024', '2026-10-26T20:00:00+07:00', '2026-10-26T20:05:00+07:00', true),
(3, '0987654321', '905837', '2026-09-01T07:50:00+07:00', '2026-09-01T07:55:00+07:00', false);
SELECT setval(pg_get_serial_sequence('ma_xac_thuc', 'id'), (SELECT max(id) FROM ma_xac_thuc));

-- 3. khong_gian
INSERT INTO khong_gian (id_khong_gian, ten_khong_gian, id_nguoi_tao, ngay_tao, che_do_rieng_tu) VALUES
(1, 'Gia phả họ Nguyễn', 1, '2025-03-12T09:00:00+07:00', false),
(2, 'Gia phả họ Trần', 3, '2025-04-02T10:30:00+07:00', true),
(3, 'Dòng họ Lê ở Đà Nẵng', 5, '2025-01-15T08:45:00+07:00', false),
(4, 'Gia phả họ Phạm', 8, '2025-01-03T14:10:00+07:00', true);
SELECT setval(pg_get_serial_sequence('khong_gian', 'id_khong_gian'), (SELECT max(id_khong_gian) FROM khong_gian));

-- 4. o_thanh_vien
INSERT INTO o_thanh_vien (id_o_thanh_vien, id_khong_gian, ho_ten, biet_danh, gioi_tinh, ngay_sinh, que_quan, con_song, ngay_mat, cccd, trang_thai_lien_ket, la_truong_toc) VALUES
(1, 1, 'Nguyễn Văn Tín', NULL, 'Nam', NULL, 'Hội An, Quảng Nam', false, '1998-09-05', NULL, 'DangNoi', false),
(2, 1, 'Phạm Thị Bình', NULL, 'Nu', '1925-08-09', 'Điện Bàn, Quảng Nam', false, '2005-07-06', NULL, 'DangNoi', false),
(3, 1, 'Nguyễn Văn Hòa', NULL, 'Nam', '1946-02-21', 'Hội An, Quảng Nam', false, '2019-02-11', NULL, 'DangNoi', true),
(4, 1, 'Trần Thị Mai', NULL, 'Nu', '1948-11-21', 'Hội An, Quảng Nam', true, NULL, '048048009911', 'DangNoi', false),
(5, 1, 'Nguyễn Văn Phúc', NULL, 'Nam', '1950-04-10', 'Hội An, Quảng Nam', false, '2021-08-09', NULL, 'DangNoi', false),
(6, 1, 'Đặng Thị Sen', NULL, 'Nu', '1953-04-12', 'Duy Xuyên, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(7, 1, 'Võ Thị Cúc', NULL, 'Nu', '1958-06-08', 'Thăng Bình, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(8, 1, 'Nguyễn Văn Nam', 'Anh Cả', 'Nam', '1968-08-12', 'Hội An, Quảng Nam', true, NULL, '048068012345', 'DangNoi', false),
(9, 1, 'Lê Thị Hạnh', NULL, 'Nu', '1970-04-27', 'Đà Nẵng', true, NULL, '048070001122', 'DangNoi', false),
(10, 1, 'Nguyễn Thị Lan', NULL, 'Nu', '1972-09-07', 'Hội An, Quảng Nam', true, NULL, '048072003456', 'DangNoi', false),
(11, 1, 'Phạm Văn Hải', NULL, 'Nam', '1969-06-13', 'Tam Kỳ, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(12, 1, 'Nguyễn Văn Bảo', NULL, 'Nam', '1977-10-06', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(13, 1, 'Nguyễn Công Danh', NULL, 'Nam', '1986-11-02', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(14, 1, 'Trương Thị Ngọc', NULL, 'Nu', '1989-09-27', 'Đại Lộc, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(15, 1, 'Nguyễn Công Đạt', NULL, 'Nam', '1988-12-24', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(16, 1, 'Ngô Thị Hà', NULL, 'Nu', '1990-11-14', 'Núi Thành, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(17, 1, 'Võ Minh Tuấn', NULL, 'Nam', '1980-02-06', 'Thăng Bình, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(18, 1, 'Nguyễn Minh Khôi', NULL, 'Nam', '1995-06-24', 'Hội An, Quảng Nam', true, NULL, '048095007890', 'DangNoi', false),
(19, 1, 'Nguyễn Thị Thảo', NULL, 'Nu', '1998-01-11', 'Hội An, Quảng Nam', true, NULL, '048098004321', 'DangNoi', false),
(20, 1, 'Võ Thị An', NULL, 'Nu', '1997-07-16', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(21, 1, 'Nguyễn Gia Hân', NULL, 'Nu', '2024-10-01', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(22, 1, 'Phạm Gia Bảo', NULL, 'Nam', '1998-07-02', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(23, 1, 'Phạm Thị Mỹ', NULL, 'Nu', '2008-08-10', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(24, 1, 'Nguyễn Minh Nghĩa', NULL, 'Nam', '2014-01-14', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(25, 1, 'Nguyễn Thị Thư', NULL, 'Nu', '2017-04-05', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(26, 1, 'Nguyễn Minh Khải', NULL, 'Nam', '2015-09-26', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(27, 1, 'Nguyễn Thị Trân', NULL, 'Nu', '2018-01-20', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(28, 1, 'Nguyễn Minh Anh', NULL, 'Nu', '2020-01-06', 'Hội An, Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(29, 1, 'Võ Văn Tâm', NULL, 'Nam', '1962-04-15', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(30, 1, 'Đỗ Thị Lụa', NULL, 'Nu', '1965-07-15', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(31, 1, 'Võ Minh Quân', NULL, 'Nam', '1990-08-02', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(32, 2, 'Trần Văn Lộc', NULL, 'Nam', '1955-11-14', 'Huế', true, NULL, NULL, 'DangNoi', true),
(33, 2, 'Ngô Thị Tâm', NULL, 'Nu', '1958-05-23', 'Huế', true, NULL, NULL, 'DangNoi', false),
(34, 2, 'Trần Văn Bình', NULL, 'Nam', '1985-01-08', 'Huế', true, NULL, NULL, 'DangNoi', false),
(35, 2, 'Trần Thị Hương', NULL, 'Nu', '1988-04-05', 'Huế', true, NULL, NULL, 'DangNoi', false),
(36, 2, 'Trần Văn Sáu', NULL, 'Nam', '1960-01-26', 'Quảng Trị', true, NULL, NULL, 'DangNoi', false),
(37, 2, 'Lý Thị Đào', NULL, 'Nu', '1963-06-04', 'Quảng Trị', true, NULL, NULL, 'DangNoi', false),
(38, 2, 'Trần Văn Bình', NULL, 'Nam', '1990-04-10', 'Quảng Trị', true, NULL, NULL, 'DangNoi', false),
(39, 3, 'Lê Văn Cảnh', NULL, 'Nam', '1920-02-28', 'Quảng Nam', false, '1995-12-01', NULL, 'DangNoi', true),
(40, 3, 'Trần Thị Sáu', NULL, 'Nu', NULL, 'Quảng Nam', false, '2001-09-17', NULL, 'DangNoi', false),
(41, 3, 'Lê Văn Đại', 'Ông Tư', 'Nam', '1945-07-24', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(42, 3, 'Lê Văn Trung', NULL, 'Nam', '1948-04-15', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(43, 3, 'Lê Thị Nga', NULL, 'Nu', '1951-03-19', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(44, 3, 'Phan Thị Hồng', NULL, 'Nu', '1947-07-05', 'Quảng Nam', false, '1972-06-14', NULL, 'DangNoi', false),
(45, 3, 'Đỗ Thị Lan', NULL, 'Nu', '1950-08-08', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(46, 3, 'Võ Thị Hoa', NULL, 'Nu', '1954-08-15', 'Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(47, 3, 'Bùi Thị Mận', NULL, 'Nu', '1960-09-20', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(48, 3, 'Hoàng Thị Lý', NULL, 'Nu', '1952-03-06', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(49, 3, 'Hồ Văn Sơn', NULL, 'Nam', '1949-11-08', 'Huế', true, NULL, NULL, 'DangNoi', false),
(50, 3, 'Mai Văn Tâm', NULL, 'Nam', '1947-04-05', 'Quảng Bình', true, NULL, NULL, 'DangNoi', false),
(51, 3, 'Lê Văn An', NULL, 'Nam', '1968-07-21', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(52, 3, 'Lê Thị Bích', NULL, 'Nu', '1971-12-14', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(53, 3, 'Lê Văn Cần', NULL, 'Nam', '1976-06-07', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(54, 3, 'Lê Thị Dung', NULL, 'Nu', '1982-06-15', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(55, 3, 'Võ Minh Hải', NULL, 'Nam', '1977-03-23', 'Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(56, 3, 'Lê Văn Em', NULL, 'Nam', '1990-07-11', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(57, 3, 'Lê Thị Phượng', NULL, 'Nu', '1993-09-11', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(58, 3, 'Lê Văn Nghĩa', NULL, 'Nam', '2000-03-17', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(59, 3, 'Lê Văn Hiếu', NULL, 'Nam', '1975-11-19', 'Đà Nẵng', true, NULL, '048075005566', 'DangNoi', false),
(60, 3, 'Lê Thị Kim', NULL, 'Nu', '1978-04-25', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(61, 3, 'Lê Thị Hạnh', NULL, 'Nu', '1970-08-16', 'Đà Nẵng', true, NULL, '048070001122', 'DangNoi', false),
(62, 3, 'Hồ Thị Thu', NULL, 'Nu', '1973-02-07', 'Huế', true, NULL, NULL, 'DangNoi', false),
(63, 3, 'Mai Văn Bình', NULL, 'Nam', '1980-09-28', 'Quảng Bình', true, NULL, NULL, 'DangNoi', false),
(64, 3, 'Đinh Thị Yến', NULL, 'Nu', '1977-07-04', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(65, 3, 'Trương Văn Phong', NULL, 'Nam', '1980-07-09', 'Quảng Nam', true, NULL, NULL, 'DangNoi', false),
(66, 3, 'Lý Thị Hà', NULL, 'Nu', '1982-07-10', 'Quảng Bình', true, NULL, NULL, 'DangNoi', false),
(67, 3, 'Châu Thị Nga', NULL, 'Nu', '1992-06-26', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(68, 3, 'Lê Minh Tú', NULL, 'Nam', '2000-10-07', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(69, 3, 'Lê Văn Khải', NULL, 'Nam', '2003-10-26', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(70, 3, 'Lê Thị Lam', NULL, 'Nu', '2006-05-23', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(71, 3, 'Trương Thị Vy', NULL, 'Nu', '2010-07-26', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(72, 3, 'Mai Văn Đạt', NULL, 'Nam', '2012-05-11', 'Quảng Bình', true, NULL, NULL, 'DangNoi', false),
(73, 3, 'Lê Văn Phát', NULL, 'Nam', '2014-06-15', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(74, 3, 'Lê Văn Khoa', NULL, 'Nam', '2017-01-06', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(75, 3, 'Lê Thị Ánh', NULL, 'Nu', '2014-10-22', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(76, 3, 'Ngô Thị Thanh', NULL, 'Nu', '2001-07-15', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(77, 3, 'Lê Hoàng Long', NULL, 'Nam', '2024-10-14', 'Đà Nẵng', true, NULL, NULL, 'DangNoi', false),
(78, 4, 'Phạm Văn Đức', NULL, 'Nam', '1940-08-21', 'Quảng Ngãi', false, '2015-10-03', NULL, 'DangNoi', true),
(79, 4, 'Võ Thị Lài', NULL, 'Nu', NULL, 'Quảng Ngãi', false, '2020-09-08', NULL, 'DangNoi', false),
(80, 4, 'Phạm Văn Hải', NULL, 'Nam', '1969-06-17', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(81, 4, 'Phạm Thị Hương', NULL, 'Nu', '1975-04-15', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(82, 4, 'Phạm Văn Thắng', NULL, 'Nam', '1972-03-20', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(83, 4, 'Đặng Thị Oanh', NULL, 'Nu', '1974-12-22', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false),
(84, 4, 'Phạm Gia Huy', NULL, 'Nam', '2000-04-21', 'Quảng Ngãi', true, NULL, NULL, 'DangNoi', false);
SELECT setval(pg_get_serial_sequence('o_thanh_vien', 'id_o_thanh_vien'), (SELECT max(id_o_thanh_vien) FROM o_thanh_vien));

-- 5. than_vien_trong_k_gian
INSERT INTO than_vien_trong_k_gian (id_than_vien_trong_k_gian, id_khong_gian, id_tai_khoan, vai_tro, id_o_thanh_vien, trang_thai, ngay_tham_gia, ngay_cam, ly_do_cam, id_nguoi_cam) VALUES
(1, 1, 1, 'Admin', 10, 'HoatDong', '2025-03-12T09:00:00+07:00', NULL, NULL, NULL),
(2, 1, 2, 'QuanLy', 8, 'HoatDong', '2025-03-14T19:30:00+07:00', NULL, NULL, NULL),
(3, 1, 3, 'ThanhVien', 18, 'HoatDong', '2025-03-20T20:00:00+07:00', NULL, NULL, NULL),
(4, 1, 4, 'ThanhVien', 19, 'HoatDong', '2025-03-21T21:15:00+07:00', NULL, NULL, NULL),
(5, 1, 5, 'ThanhVien', 9, 'HoatDong', '2025-03-22T08:05:00+07:00', NULL, NULL, NULL),
(6, 1, 6, 'ThanhVien', 4, 'HoatDong', '2025-03-25T09:30:00+07:00', NULL, NULL, NULL),
(7, 1, 7, 'ThanhVienHo', NULL, 'HoatDong', '2025-04-02T10:00:00+07:00', NULL, NULL, NULL),
(8, 1, 8, 'KhachTam', NULL, 'HoatDong', '2026-10-04T14:20:00+07:00', NULL, NULL, NULL),
(9, 1, 9, 'KhachTam', NULL, 'DaRoi', '2026-09-18T10:05:00+07:00', NULL, NULL, NULL),
(10, 1, 10, 'ThanhVien', 29, 'BiCam', '2025-04-10T08:00:00+07:00', '2026-08-15T21:30:00+07:00', 'Tự ý sửa thông tin của nhiều thành viên khi chưa được phép', 1),
(11, 2, 3, 'Admin', NULL, 'HoatDong', '2025-04-02T10:30:00+07:00', NULL, NULL, NULL),
(12, 2, 1, 'ThanhVienHo', NULL, 'HoatDong', '2025-04-20T16:00:00+07:00', NULL, NULL, NULL),
(13, 3, 5, 'Admin', 61, 'HoatDong', '2025-01-15T08:45:00+07:00', NULL, NULL, NULL),
(14, 3, 3, 'QuanLy', NULL, 'HoatDong', '2025-05-08T09:00:00+07:00', NULL, NULL, NULL),
(15, 3, 12, 'ThanhVien', 59, 'HoatDong', '2025-02-01T10:00:00+07:00', NULL, NULL, NULL),
(16, 3, 13, 'ThanhVienHo', NULL, 'HoatDong', '2025-06-12T14:30:00+07:00', NULL, NULL, NULL),
(17, 3, 14, 'KhachTam', NULL, 'HoatDong', '2026-09-30T09:12:00+07:00', NULL, NULL, NULL),
(18, 3, 15, 'ThanhVien', 63, 'HoatDong', '2025-07-01T08:30:00+07:00', NULL, NULL, NULL),
(19, 4, 8, 'Admin', 81, 'HoatDong', '2025-01-03T14:10:00+07:00', NULL, NULL, NULL),
(20, 4, 3, 'ThanhVienHo', NULL, 'HoatDong', '2025-05-20T11:00:00+07:00', NULL, NULL, NULL);
SELECT setval(pg_get_serial_sequence('than_vien_trong_k_gian', 'id_than_vien_trong_k_gian'), (SELECT max(id_than_vien_trong_k_gian) FROM than_vien_trong_k_gian));

-- 6. quan_he_cha_me
INSERT INTO quan_he_cha_me (id_con, id_phu_huynh, loai_qhe_voi_con, ngay_xac_lap, hien_thi_lien_ket) VALUES
(3, 1, 'Ruot', '1946-09-02', true),
(3, 2, 'Ruot', '1946-09-02', true),
(5, 1, 'Ruot', '1950-11-30', true),
(5, 2, 'Ruot', '1950-11-30', true),
(8, 3, 'Ruot', '1968-08-12', true),
(8, 4, 'Ruot', '1968-08-12', true),
(10, 3, 'Ruot', '1972-09-07', true),
(10, 4, 'Ruot', '1972-09-07', true),
(12, 5, 'Ruot', '1977-10-06', true),
(12, 6, 'Ruot', '1977-10-06', true),
(13, 5, 'Ruot', '1986-11-02', true),
(13, 7, 'Ruot', '1986-11-02', true),
(15, 5, 'Ruot', '1988-12-24', false),
(15, 7, 'Ruot', '1988-12-24', false),
(17, 7, 'Ruot', '1980-02-06', true),
(17, 5, 'Ke', '1985-06-20', true),
(18, 8, 'Ruot', '1995-06-24', true),
(18, 9, 'Ruot', '1995-06-24', true),
(19, 8, 'Ruot', '1998-01-11', true),
(19, 9, 'Ruot', '1998-01-11', true),
(22, 10, 'Ruot', '1998-07-02', true),
(22, 11, 'Ruot', '1998-07-02', true),
(23, 10, 'Nuoi', '2010-05-10', true),
(24, 13, 'Ruot', '2014-01-14', true),
(24, 14, 'Ruot', '2014-01-14', true),
(25, 13, 'Ruot', '2017-04-05', true),
(25, 14, 'Ruot', '2017-04-05', true),
(26, 15, 'Ruot', '2015-09-26', true),
(26, 16, 'Ruot', '2015-09-26', true),
(27, 15, 'Ruot', '2018-01-20', true),
(27, 16, 'Ruot', '2018-01-20', true),
(28, 15, 'Ruot', '2020-01-06', true),
(28, 16, 'Ruot', '2020-01-06', true),
(21, 18, 'Ruot', '2024-10-01', true),
(21, 20, 'Ruot', '2024-10-01', true),
(31, 29, 'Ruot', '1990-08-02', true),
(31, 30, 'Ruot', '1990-08-02', true),
(34, 32, 'Ruot', '1985-01-08', true),
(34, 33, 'Ruot', '1985-01-08', true),
(35, 32, 'Ruot', '1988-04-05', true),
(35, 33, 'Ruot', '1988-04-05', true),
(38, 36, 'Ruot', '1990-04-10', true),
(38, 37, 'Ruot', '1990-04-10', true),
(41, 39, 'Ruot', '1945-07-24', true),
(41, 40, 'Ruot', '1945-07-24', true),
(42, 39, 'Ruot', '1948-04-15', true),
(42, 40, 'Ruot', '1948-04-15', true),
(43, 39, 'Ruot', '1951-03-19', true),
(43, 40, 'Ruot', '1951-03-19', true),
(51, 41, 'Ruot', '1968-07-21', true),
(51, 44, 'Ruot', '1968-07-21', true),
(52, 41, 'Ruot', '1971-12-14', true),
(52, 44, 'Ruot', '1971-12-14', true),
(53, 41, 'Ruot', '1976-06-07', true),
(53, 45, 'Ruot', '1976-06-07', true),
(54, 41, 'Ruot', '1982-06-15', true),
(54, 46, 'Ruot', '1982-06-15', true),
(55, 46, 'Ruot', '1977-03-23', true),
(55, 41, 'Ke', '1981-03-14', true),
(56, 41, 'Ruot', '1990-07-11', true),
(56, 47, 'Ruot', '1990-07-11', true),
(57, 41, 'Ruot', '1993-09-11', true),
(57, 47, 'Ruot', '1993-09-11', true),
(58, 41, 'Nuoi', '2002-06-15', true),
(58, 47, 'Nuoi', '2002-06-15', true),
(59, 42, 'Ruot', '1975-11-19', true),
(59, 48, 'Ruot', '1975-11-19', true),
(60, 42, 'Ruot', '1978-04-25', true),
(60, 48, 'Ruot', '1978-04-25', true),
(61, 42, 'Ruot', '1970-08-16', true),
(61, 48, 'Ruot', '1970-08-16', true),
(62, 43, 'Ruot', '1973-02-07', true),
(62, 49, 'Ruot', '1973-02-07', true),
(63, 43, 'Ruot', '1980-09-28', false),
(63, 50, 'Ruot', '1980-09-28', false),
(68, 51, 'Ruot', '2000-10-07', true),
(68, 60, 'Ruot', '2000-10-07', true),
(69, 59, 'Ruot', '2003-10-26', true),
(69, 64, 'Ruot', '2003-10-26', true),
(70, 59, 'Ruot', '2006-05-23', true),
(70, 64, 'Ruot', '2006-05-23', true),
(71, 54, 'Ruot', '2010-07-26', true),
(71, 65, 'Ruot', '2010-07-26', true),
(72, 63, 'Ruot', '2012-05-11', true),
(72, 66, 'Ruot', '2012-05-11', true),
(73, 56, 'Ruot', '2014-06-15', true),
(73, 67, 'Ruot', '2014-06-15', true),
(74, 56, 'Ruot', '2017-01-06', true),
(74, 67, 'Ruot', '2017-01-06', true),
(75, 53, 'Ruot', '2014-10-22', true),
(75, 57, 'Ruot', '2014-10-22', true),
(77, 68, 'Ruot', '2024-10-14', true),
(77, 76, 'Ruot', '2024-10-14', true),
(80, 78, 'Ruot', '1969-06-17', true),
(80, 79, 'Ruot', '1969-06-17', true),
(81, 78, 'Ruot', '1975-04-15', true),
(81, 79, 'Ruot', '1975-04-15', true),
(82, 78, 'Ruot', '1972-03-20', true),
(82, 79, 'Ruot', '1972-03-20', true),
(84, 82, 'Ruot', '2000-04-21', true),
(84, 83, 'Ruot', '2000-04-21', true);

-- 7. q_he_hon_nhan
INSERT INTO q_he_hon_nhan (id, id_chong, id_vo, ngay_coi, ngay_ly_hon, trang_thai, thu_tu_hon_nhan, hien_thi_lien_ket) VALUES
(1, 1, 2, '1944-09-28', NULL, 'Goa', 1, true),
(2, 3, 4, '1966-02-17', NULL, 'Goa', 1, true),
(3, 5, 6, '1975-01-05', '1983-02-19', 'DaLyHon', 1, true),
(4, 5, 7, '1985-08-03', NULL, 'Goa', 2, true),
(5, 8, 9, '1993-02-02', NULL, 'DangKetHon', 1, true),
(6, 11, 10, '1996-12-08', NULL, 'DangKetHon', 1, true),
(7, 13, 14, '2012-06-28', NULL, 'DangKetHon', 1, true),
(8, 15, 16, '2013-10-26', NULL, 'DangKetHon', 1, true),
(9, 18, 20, '2022-11-20', NULL, 'DangKetHon', 1, true),
(10, 29, 30, '1988-04-20', NULL, 'DangKetHon', 1, true),
(11, 32, 33, '1983-04-02', NULL, 'DangKetHon', 1, true),
(12, 36, 37, '1988-09-28', NULL, 'DangKetHon', 1, true),
(13, 39, 40, '1943-05-22', NULL, 'Goa', 1, true),
(14, 41, 44, '1966-12-08', NULL, 'Goa', 1, true),
(15, 41, 45, '1974-11-27', '1980-07-18', 'DaLyHon', 2, true),
(16, 41, 46, '1981-01-27', '1987-04-05', 'DaLyHon', 3, true),
(17, 41, 47, '1988-06-14', NULL, 'DangKetHon', 4, true),
(18, 42, 48, '1969-05-09', NULL, 'DangKetHon', 1, true),
(19, 49, 43, '1971-06-21', '1976-11-12', 'DaLyHon', 1, true),
(20, 50, 43, '1978-06-02', NULL, 'DangKetHon', 2, true),
(21, 51, 60, '1999-09-11', NULL, 'DangKetHon', 1, true),
(22, 53, 57, '2012-10-19', NULL, 'DangKetHon', 1, true),
(23, 55, 52, '1999-06-27', NULL, 'DangKetHon', 1, true),
(24, 59, 64, '2001-06-14', NULL, 'DangKetHon', 1, true),
(25, 65, 54, '2008-11-08', NULL, 'DangKetHon', 1, true),
(26, 63, 66, '2010-09-27', NULL, 'DangKetHon', 1, true),
(27, 56, 67, '2012-11-04', NULL, 'DangKetHon', 1, true),
(28, 68, 76, '2022-01-15', NULL, 'DangKetHon', 1, true),
(29, 78, 79, '1967-05-20', NULL, 'Goa', 1, true),
(30, 82, 83, '1998-03-22', NULL, 'DangKetHon', 1, true);
SELECT setval(pg_get_serial_sequence('q_he_hon_nhan', 'id'), (SELECT max(id) FROM q_he_hon_nhan));

-- 8. avatar
INSERT INTO avatar (id_avatar, id_o_thanh_vien, duong_dan_anh, loai_khung, hieu_ung, trang_thai, ngay_tao) VALUES
(1, 8, 'avatars/nam_20250910.jpg', 'Tron', 'Goc', 'DangDung', '2025-09-10T09:00:00+07:00'),
(2, 8, 'avatars/nam_20240615.jpg', 'Tron', 'Goc', 'LichSu', '2024-06-15T09:00:00+07:00'),
(3, 8, 'avatars/nam_20230202.jpg', 'VuongBoGoc', 'CoDien', 'LichSu', '2023-02-02T09:00:00+07:00'),
(4, 8, 'avatars/nam_20211020.jpg', 'Khong', 'Goc', 'LichSu', '2021-10-20T09:00:00+07:00'),
(5, 10, 'avatars/lan_20250312.jpg', 'VuongBoGoc', 'DenTrang', 'DangDung', '2025-03-12T09:30:00+07:00'),
(6, 3, 'avatars/hoa_20250320.jpg', 'VienNau', 'CoDien', 'DangDung', '2025-03-20T10:00:00+07:00'),
(7, 18, 'avatars/khoi_20250320.jpg', 'Tron', 'Goc', 'DangDung', '2025-03-20T20:10:00+07:00'),
(8, 19, 'avatars/thao_20250321.jpg', 'Tron', 'Goc', 'DangDung', '2025-03-21T21:20:00+07:00'),
(9, 41, 'avatars/le_dai_20250201.jpg', 'VienNau', 'Goc', 'DangDung', '2025-02-01T10:30:00+07:00'),
(10, 61, 'avatars/le_hanh_20250115.jpg', 'Tron', 'Goc', 'DangDung', '2025-01-15T09:00:00+07:00'),
(11, 39, 'avatars/le_canh_20250115.jpg', 'VienNau', 'CoDien', 'DangDung', '2025-01-15T09:30:00+07:00');
SELECT setval(pg_get_serial_sequence('avatar', 'id_avatar'), (SELECT max(id_avatar) FROM avatar));

-- 9. cuoc_doi
INSERT INTO cuoc_doi (id_cuoc_doi, id_o_thanh_vien, id_nguoi_viet, noi_dung, ngay_cap_nhat) VALUES
(1, 8, 1, 'Ông Nguyễn Văn Nam sinh năm 1968 tại Hội An, Quảng Nam. Ông là con trai cả của cụ Nguyễn Văn Hòa và cụ Trần Thị Mai. Từ nhỏ ông đã theo cha học nghề mộc, sau này mở xưởng nhỏ và nuôi dạy hai con khôn lớn. Ông luôn là người giữ gìn nếp nhà và các ngày giỗ chạp của dòng họ.', '2026-09-20T20:00:00+07:00'),
(2, 3, 2, 'Cụ Nguyễn Văn Hòa sinh năm 1946, là trưởng tộc họ Nguyễn trong gần hai mươi năm. Cụ chăm lo nhà thờ họ và duy trì lệ giỗ tổ hằng năm cho tới khi mất vào năm 2019.', '2026-08-02T08:30:00+07:00'),
(3, 5, 1, 'Cụ Nguyễn Văn Phúc là em của cụ Hòa. Cụ lập gia đình hai lần, lần đầu với bà Đặng Thị Sen, lần sau với bà Võ Thị Cúc, và nuôi dạy con riêng của bà Cúc như con ruột.', '2026-08-10T19:00:00+07:00'),
(4, 41, 5, 'Ông Lê Văn Đại là con trai cả của cụ Lê Văn Cảnh. Ông trải qua bốn lần kết hôn, có con ruột, con kế và một người con nuôi. Ông làm chủ xưởng đóng ghe thuyền lâu năm ở Đà Nẵng và giữ nếp giỗ tổ của dòng họ.', '2026-09-05T18:30:00+07:00'),
(5, 39, 5, 'Cụ Lê Văn Cảnh là người đầu tiên đưa gia đình từ Quảng Nam ra lập nghiệp ở Đà Nẵng, mở đầu cho dòng họ Lê ở đây. Cụ là trưởng tộc đầu tiên.', '2026-09-05T18:00:00+07:00');
SELECT setval(pg_get_serial_sequence('cuoc_doi', 'id_cuoc_doi'), (SELECT max(id_cuoc_doi) FROM cuoc_doi));

-- 10. binh_luan
INSERT INTO binh_luan (id_binh_luan, id_cuoc_doi, id_nguoi_binh_luan, noi_dung, ngay_binh_luan) VALUES
(1, 1, 5, 'Ông nhà tôi luôn nhắc con cháu phải nhớ ngày giỗ ông bà.', '2026-10-26T20:30:00+07:00'),
(2, 1, 3, 'Con còn nhớ những buổi chiều ba dạy con đóng chiếc ghế nhỏ.', '2026-10-26T09:10:00+07:00'),
(3, 1, 4, 'Cảm ơn cô Lan đã viết lại tiểu sử của ba.', '2026-10-24T21:45:00+07:00'),
(4, 2, 6, 'Cảm ơn Nam đã viết lại về ông. Ông thương con cháu lắm.', '2026-08-03T07:40:00+07:00'),
(5, 2, 2, 'Con xin bổ sung: ba thường dậy sớm quét dọn nhà thờ vào mỗi dịp rằm.', '2026-08-03T21:00:00+07:00'),
(6, 3, 3, 'Cháu nhớ chú Phúc hay kể chuyện làm ăn ngày trước.', '2026-08-12T20:20:00+07:00'),
(7, 4, 12, 'Bác Đại là người giữ lệ giỗ tổ của họ mình nhiều năm nay.', '2026-09-06T08:15:00+07:00'),
(8, 4, 3, 'Xin ghi nhận thêm: bác đối xử với con kế và con nuôi như con ruột.', '2026-09-07T19:50:00+07:00');
SELECT setval(pg_get_serial_sequence('binh_luan', 'id_binh_luan'), (SELECT max(id_binh_luan) FROM binh_luan));

-- 11. thanh_tuu
INSERT INTO thanh_tuu (id_thanh_tuu, id_o_thanh_vien, ten_thanh_tuu, mo_ta, nam) VALUES
(1, 8, 'Nghệ nhân mộc tiêu biểu thành phố Hội An', 'Được UBND thành phố ghi nhận vì giữ gìn nghề mộc truyền thống của địa phương.', 2019),
(2, 8, 'Trùng tu nhà thờ họ Nguyễn', 'Đứng ra vận động con cháu đóng góp và trực tiếp làm phần cửa gỗ, hoành phi cho nhà thờ họ.', 2014),
(3, 8, 'Mở xưởng mộc gia đình', 'Xưởng nhỏ do ông cùng vợ gây dựng, tạo việc làm cho nhiều người trong xóm.', 2005),
(4, 8, 'Giải nhì hội thi tay nghề thợ mộc tỉnh Quảng Nam', 'Giải thưởng đầu tiên trong nghề.', 1990),
(5, 10, 'Giáo viên dạy giỏi cấp thành phố', 'Được công nhận sau nhiều năm giảng dạy bậc tiểu học.', 2010),
(6, 3, 'Giữ chức trưởng tộc họ Nguyễn', 'Đảm nhiệm vai trò trưởng tộc và duy trì lệ giỗ tổ hằng năm.', 1998),
(7, 18, 'Tốt nghiệp loại giỏi Đại học Bách khoa Đà Nẵng', NULL, 2018),
(8, 41, 'Chủ xưởng đóng ghe thuyền Đà Nẵng', 'Gây dựng xưởng và duy trì hoạt động qua nhiều năm.', 1995),
(9, 61, 'Bác sĩ chuyên khoa I', NULL, 2005),
(10, 59, 'Kỹ sư xây dựng công trình cầu đường', 'Tham gia nhiều công trình giao thông tại miền Trung.', 2000);
SELECT setval(pg_get_serial_sequence('thanh_tuu', 'id_thanh_tuu'), (SELECT max(id_thanh_tuu) FROM thanh_tuu));

-- 12. ma_code
INSERT INTO ma_code (ma, id_khong_gian, id_nguoi_tao, ngay_tao, ngay_het_han, da_su_dung, id_nguoi_da_dung, ngay_su_dung) VALUES
('KT7H29QX', 1, 2, now() - interval '1 minutes', now() + interval '4 minutes', false, NULL, NULL),
('HD4P8W2M', 1, 1, '2026-10-04T14:16:00+07:00', '2026-10-04T14:21:00+07:00', true, 8, '2026-10-04T14:20:00+07:00'),
('LM5C3R7K', 1, 3, '2026-09-18T10:01:00+07:00', '2026-09-18T10:06:00+07:00', true, 9, '2026-09-18T10:05:00+07:00'),
('EX9T1B6Z', 1, 7, '2026-09-01T08:00:00+07:00', '2026-09-01T08:05:00+07:00', false, NULL, NULL),
('PH2Q7N4D', 4, 8, now() - interval '1 minutes', now() + interval '4 minutes', false, NULL, NULL),
('LE8V3J5H', 3, 5, now() - interval '1 minutes', now() + interval '4 minutes', false, NULL, NULL),
('LE2Y6S9F', 3, 5, '2026-09-30T09:08:00+07:00', '2026-09-30T09:13:00+07:00', true, 14, '2026-09-30T09:12:00+07:00');

COMMIT;

-- ---------------------------------------------------------------------
-- Kiểm tra số dòng (đặt SAU COMMIT để SQL Editor hiện bảng kết quả này): cột ket_qua phải là OK ở mọi dòng (số mong đợi theo GiaPha_MoTaDuLieuMau.txt, mục 2)
-- ---------------------------------------------------------------------
SELECT bang, so_dong, mong_doi, CASE WHEN so_dong = mong_doi THEN 'OK' ELSE 'LECH' END AS ket_qua
FROM (
    SELECT 'tai_khoan' AS bang, count(*) AS so_dong, 30 AS mong_doi FROM tai_khoan
    UNION ALL SELECT 'ma_xac_thuc', count(*), 3 FROM ma_xac_thuc
    UNION ALL SELECT 'khong_gian', count(*), 4 FROM khong_gian
    UNION ALL SELECT 'o_thanh_vien', count(*), 84 FROM o_thanh_vien
    UNION ALL SELECT 'than_vien_trong_k_gian', count(*), 20 FROM than_vien_trong_k_gian
    UNION ALL SELECT 'quan_he_cha_me', count(*), 101 FROM quan_he_cha_me
    UNION ALL SELECT 'q_he_hon_nhan', count(*), 30 FROM q_he_hon_nhan
    UNION ALL SELECT 'avatar', count(*), 11 FROM avatar
    UNION ALL SELECT 'cuoc_doi', count(*), 5 FROM cuoc_doi
    UNION ALL SELECT 'binh_luan', count(*), 8 FROM binh_luan
    UNION ALL SELECT 'thanh_tuu', count(*), 10 FROM thanh_tuu
    UNION ALL SELECT 'ma_code', count(*), 7 FROM ma_code
) t;

-- ---------------------------------------------------------------------
-- LÀM MỚI CÁC MÃ CÓ THỜI HẠN (chạy riêng khi cần thử lại, mỗi lần được thêm khoảng 4 phút)
-- ---------------------------------------------------------------------
-- UPDATE ma_code
--    SET ngay_tao = now() - interval '1 minute', ngay_het_han = now() + interval '4 minutes',
--        da_su_dung = false, id_nguoi_da_dung = NULL, ngay_su_dung = NULL
--  WHERE ma IN ('KT7H29QX', 'PH2Q7N4D', 'LE8V3J5H');
-- UPDATE ma_xac_thuc
--    SET ngay_tao = now(), het_han = now() + interval '5 minutes'
--  WHERE id = 1;
