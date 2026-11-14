INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.THE_VIET.NOTIFY.APPOINTMENT.APPOINTMENT_DATE_BEFORE', '1', 
'Cấu hình thông báo nhắc sắp đến ngày tái khám (trên app Thẻ Việt) trước bao nhiêu ngày tính đến ngày tái khám.'|| CHR(13) || CHR(10) ||
'Ví dụ, nếu nhập giá trị là 3 thì (tối) hôm nay sẽ nhắc lịch tái khám đối với các bệnh nhân có lịch tái khám vào ngày hôm nay + 3.', '01057', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.THE_VIET.NOTIFY.APPOINTMENT.APPOINTMENT_DATE_BEFORE');

COMMIT;