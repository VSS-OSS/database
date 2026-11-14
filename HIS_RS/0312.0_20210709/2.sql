INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.RegisterV2.FocusExecuteRoomOption', null, 'Tùy chọn xử lý khi hiển thị poup chọn phòng'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị popup và foucs vào ô cho phép nhập từ khóa tìm kiếm, muốn chọn 1 phòng thì nhấn phím mũi tên xuống sau đó chọn' || CHR(13) || CHR(10) ||
'- Khác: Hiển thị popup và focus vào dòng đầu tiên của danh sách phòng cho phép chọn phòng luôn, nếu muốn tìm kiếm thì phải dùng chuột click vào ô chọn sau đó mới nhập từ khóa tìm kiếm'
, '');

COMMIT;