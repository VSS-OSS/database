UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Bắt buộc nhập tờ điều trị đối với bệnh nhân nội trú'|| CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập tờ điều trị đối với bệnh nhân nội trú, bệnh nhân cấp cứu' || CHR(13) || CHR(10) ||
'- 3: Chỉ bắt buộc nhập tờ điều trị đối với đơn có thuốc khi kê đơn điều trị, tủ trực; không bắt buộc nhập tờ điều trị với đơn chỉ có vật tư' || CHR(13) || CHR(10) ||
'- khác 1,2,3 thì không bắt buộc'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.PRESCRIPTION.IS_TRACKING_REQUIRED';
COMMIT;