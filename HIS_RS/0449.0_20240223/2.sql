INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignPrescriptionPK.PrescriptionTypeOption', '', 
'Tùy chọn loại đơn thuốc khi kê đơn từ chức năng “Xử lý dịch vụ” hoặc “Xử lý phẫu thuật, thủ thuật” với diện điều trị ban ngày'|| CHR(13) || CHR(10) ||
'- 1: Đơn điều trị nội trú' || CHR(13) || CHR(10) ||
'- Khác 1: Đơn phòng khám', '01094',  'HIS.Desktop.Plugins.ServiceExecute,HIS.Desktop.Plugins.SurgServiceReqExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionPK.PrescriptionTypeOption');
