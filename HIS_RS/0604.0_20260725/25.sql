INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ServiceExecute.IsKeepCameraConnectionOnSwitchPatient', '',
'Bật/tắt việc giữ luồng video camera khi chuyển từ bệnh nhân này sang bệnh nhân khác trong màn Xử lý khám/cls/pttt. Mặc định TẮT → an toàn đa viện (chỉ khai báo/bật cho BV HAGL; viện khác không khai báo = giữ nguyên hành vi hiện tại).'|| CHR(13) || CHR(10) ||
'1 = bật giữ kết nối camera khi chuyển bệnh nhân / khác 1 = giữ nguyên hành vi hiện tại', '01358',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.IsKeepCameraConnectionOnSwitchPatient');
COMMIT;