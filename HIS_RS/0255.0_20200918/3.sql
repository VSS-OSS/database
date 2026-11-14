WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = '1- Khi người dùng nhấn enter, sẽ bỏ qua không focus vào ô nhập mã phòng mà focus luôn vào combobox chọn phòng khám (ở phần chọn phòng khám của màn hình đăng ký tiếp đón 2)'
WHERE KEY = 'HIS.Desktop.Plugins.Register.ByPassTextboxRoomCode';

UPDATE HIS_CONFIG SET DESCRIPTION = '1- Màn hình đăng ký tiếp đón chỉ hiển thị các phòng khám cùng khoa với phòng mà người dùng đang làm việc'
WHERE KEY = 'HIS.Desktop.Plugins.Register.IsShowingExamRoomInDepartment';

COMMIT;