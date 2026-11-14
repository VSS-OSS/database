INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.BENH_NHAN.NOTIFY.OPTION', '', 
'Tự động gửi thông báo có kết quả cận lâm sàng/ nhắc sắp đến lượt khám/ nhắc đến ngày tài khám trên app Bệnh Nhân đối với bệnh nhân có thông tin thẻ Việt.' 
|| CHR(13) || CHR(10) || '1 - Tự động', '01098',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.BENH_NHAN.NOTIFY.OPTION');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.BENH_NHAN.NOTIFY.NUM_ORDER_BEFORE', '', 
'Cấu hình cần thông báo nhắc sắp đến lượt khám (trên app Bệnh Nhân) trước bao nhiêu số trước khi đến lượt khám. Ví dụ, nếu nhập giá trị là 3 thì khi bác sỹ bắt đầu khám cho bệnh nhân có số thứ tự là N thì hệ thống sẽ gửi thông báo nhắc cho bệnh nhân có số thứ tự N + 3 (nếu bệnh nhân này có thông tin thẻ Việt).', '01099',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.BENH_NHAN.NOTIFY.NUM_ORDER_BEFORE');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.BENH_NHAN.NOTIFY.APPOINTMENT_DATE_BEFORE', '', 
'Cấu hình thông báo nhắc sắp đến ngày tái khám (trên app Thẻ Việt) trước bao nhiêu ngày tính đến ngày tái khám. Ví dụ, nếu nhập giá trị là 3 thì (tối) hôm nay sẽ nhắc lịch tái khám đối với các bệnh nhân có lịch tái khám vào ngày hôm nay + 3.', '01100',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.BENH_NHAN.NOTIFY.APPOINTMENT_DATE_BEFORE');