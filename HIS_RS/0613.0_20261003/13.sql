INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.BrowseExportTicket.CheckIntructionTimeDM',
null,
'Cảnh báo, Chặn thời gian duyệt không được nhỏ hơn hoặc bằng thời gian y lệnh máu. Áp dụng khi duyệt đơn máu ở chức năng Duyệt phiếu xuất, so sánh thời gian hiện tại với thời gian y lệnh máu (đến phút)' || CHR(13) || CHR(10) ||
'- 1: Cảnh báo, người dùng xác nhận để tiếp tục duyệt' || CHR(13) || CHR(10) ||
'- 2: Chặn, không cho duyệt' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không kiểm tra', '01442', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BrowseExportTicket.CheckIntructionTimeDM');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'SAMPLE.WAITING_SCREEN.OPTION', '',
'Chọn màn hình chờ dùng cho phòng lấy mẫu.' || CHR(13) || CHR(10) ||
'Mặc định TẮT để không ảnh hưởng các đơn vị đang sử dụng.' || CHR(13) || CHR(10) ||
'- 1: Dùng màn hình chờ bản Nghệ An (một lưới danh sách chờ + dòng chữ lớn tên bệnh nhân đang được gọi).' || CHR(13) || CHR(10) ||
'- Rỗng hoặc giá trị khác: Giữ nguyên màn hình chờ hiện tại.' || CHR(13) || CHR(10) ||
'Màn hình mở từ: Phòng lấy mẫu > chọn phòng màn hình chờ > bật Màn hình mở rộng.',
'01443',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'SAMPLE.WAITING_SCREEN.OPTION');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'SAMPLE.WAITING_SCREEN.DISPLAY', '',
'Toàn bộ phần hiển thị của màn hình chờ lấy mẫu bản Nghệ An, gộp trong một key.' || CHR(13) || CHR(10) ||
'Giá trị gồm 13 đoạn ngăn cách bằng dấu |, đúng thứ tự dưới đây.' || CHR(13) || CHR(10) ||
'Đoạn để trống thì dùng mặc định của giao diện. Thiếu đoạn cuối cũng không sao.' || CHR(13) || CHR(10) ||
'Đoạn màu là 3 số RGB ngăn cách bằng dấu phẩy; không đủ 3 số thì bị bỏ qua, giữ màu thiết kế sẵn.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- THỨ TỰ 13 ĐOẠN ---' || CHR(13) || CHR(10) ||
'1. Tên tổ chức (chuỗi)' || CHR(13) || CHR(10) ||
'2. Màu chữ tên phòng lấy mẫu (R,G,B)' || CHR(13) || CHR(10) ||
'3. Cỡ chữ tên phòng lấy mẫu (số)' || CHR(13) || CHR(10) ||
'4. Màu chữ tên người đăng nhập (R,G,B)' || CHR(13) || CHR(10) ||
'5. Cỡ chữ tên người đăng nhập (số)' || CHR(13) || CHR(10) ||
'6. Màu nền màn hình (R,G,B)' || CHR(13) || CHR(10) ||
'7. Màu nền các dòng trong lưới (R,G,B)' || CHR(13) || CHR(10) ||
'8. Màu nền dòng tiêu đề lưới (R,G,B)' || CHR(13) || CHR(10) ||
'9. Màu chữ dòng tiêu đề lưới (R,G,B)' || CHR(13) || CHR(10) ||
'10. Màu chữ các dòng trong lưới (R,G,B)' || CHR(13) || CHR(10) ||
'11. Cỡ chữ các dòng trong lưới (số)' || CHR(13) || CHR(10) ||
'12. Chu kỳ tải lại danh sách, tính bằng GIÂY (số). Đây cũng là nhịp nhấp nháy của dòng đang được gọi.' || CHR(13) || CHR(10) ||
'13. Số bệnh nhân tối đa hiển thị (số). Bỏ trống thì lấy 10.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- VÍ DỤ ĐẦY ĐỦ ---' || CHR(13) || CHR(10) ||
'BENH VIEN HNDK NGHE AN|255,255,0|36|255,255,255|20|0,51,102|0,51,102|0,41,82|255,255,0|255,255,255|20|5|10' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- VÍ DỤ CHỈ ĐỔI CỠ CHỮ VÀ CHU KỲ, CÒN LẠI ĐỂ MẶC ĐỊNH ---' || CHR(13) || CHR(10) ||
'||36||20||||||20|5|' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Lưu ý: dòng bệnh nhân đang được gọi luôn bị đè thành Arial 29 đậm, nền xanh chữ vàng, không chỉnh được bằng cấu hình.',
'01444',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'SAMPLE.WAITING_SCREEN.DISPLAY');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.BedHistory.IsAutoShareBed', NULL,
'Tự động bắt đầu, kết thúc giường nằm đơn/nằm ghép của các bệnh nhân cùng giường tại chức năng "Lịch sử giường"' || CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng', '01445', 'HIS.Desktop.Plugins.BedHistory'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BedHistory.IsAutoShareBed');

COMMIT;