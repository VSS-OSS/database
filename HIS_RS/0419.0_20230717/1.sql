INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.THE_VIET.NOTIFY.EXAM.NUM_ORDER_BEFORE', '', 
'Cấu hình cần thông báo nhắc sắp đến lượt khám (trên app Thẻ Việt) trước bao nhiêu số trước khi đến lượt khám.'|| CHR(13) || CHR(10) ||
'Ví dụ, nếu nhập giá trị là 3 thì khi bác sỹ bắt đầu khám cho bệnh nhân có số thứ tự là N thì hệ thống sẽ gửi thông báo nhắc cho bệnh nhân có số thứ tự N + 3 (nếu bệnh nhân này có thông tin số điện thoại di động).', '01055',  'HIS.Desktop.Plugins.ExecuteRoom'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.THE_VIET.NOTIFY.EXAM.NUM_ORDER_BEFORE');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.THE_VIET.NOTIFY.SUBCLINICAL_RESULT', '0', 
'- 1: Tự động gửi thông báo có kết quả cận lâm sàng trên app Thẻ Việt đối với bệnh nhân có thông tin số điện thoại'|| CHR(13) || CHR(10) ||
'- 0: Không tự động gửi thông báo', '01056',  'HIS.Desktop.Plugins.ConnectionTest,HIS.Desktop.Plugins.TestServiceReqExcute,HIS.Desktop.Plugins.TestServiceExecute,HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.THE_VIET.NOTIFY.SUBCLINICAL_RESULT');

COMMIT;
