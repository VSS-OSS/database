INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_ANTIBIOTIC_REQUEST.POLICY_OPTION', '', 
'Tùy chọn cơ chế quản lý phiếu yêu cầu sử dụng kháng sinh:'|| CHR(13) || CHR(10) ||
'- 1: Yêu cầu sử dụng kháng sinh cho từng đơn thuốc được kê.' || CHR(13) || CHR(10) ||
'- 2: Yêu cầu sử dụng kháng sinh cho từng đợt dùng kháng sinh (các đơn có thời gian y lệnh nằm trong khoảng thời gian yêu cầu đã được duyệt trước đó sẽ không cần tạo lại yêu cầu).', 
'01093',  'HIS.Desktop.Plugins.AssignPrescriptionPK, HIS.Desktop.Plugins.AntibioticRequest'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_ANTIBIOTIC_REQUEST.POLICY_OPTION');