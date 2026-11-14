INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.AUTO_SET_ICD_WHEN_PRESCRIPTION_EXAM', '', 
'Cấu hình tự động cập nhật chẩn đoán của kê đơn phòng khám giống với chẩn đoán ở xử lý khám và ngược lại'|| CHR(13) || CHR(10) ||
'- 1: Tự động cập nhật' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động cập nhật', '01082',  'HIS.Desktop.Plugins.ServiceReqUpdateInstruction, HIS.Desktop.Plugins.ExamServiceReqExecute, HIS.Desktop.Plugins.AssignPrescriptionPK, HIS.Desktop.Plugins.AssignPrescriptionYHCT'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.AUTO_SET_ICD_WHEN_PRESCRIPTION_EXAM');
