INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterV2.PatientAdvance', '',
'Kiểm tra trùng số điện thoại khi tiếp đón'|| CHR(13) || CHR(10) ||
'1 sẽ cảnh báo nếu trùng nhấn Có sẽ bỏ qua để tiếp tục điền thông tin tiếp đón. Nhấn Không sẽ tự động tìm kiếm bệnh nhân cũ hiện lên màn hình'|| CHR(13) || CHR(10) ||
'2 chặn nếu trùng, nhấn Đồng ý sẽ tự động tìm kiếm bệnh nhân cũ theo số điện thoại đang nhập để gợi ý chọn bệnh nhân cũ, không cho tiếp đón mới.'|| CHR(13) || CHR(10) ||
'khác 1,2 không xử lý gì',
'01386',
'HIS.Desktop.Plugins.RegisterV2.PatientAdvance'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.PatientAdvance');

COMMIT;