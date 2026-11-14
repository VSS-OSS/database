INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.IsCheckSubIcdExceedLimit', '', 
'Cấu hình chặn hoặc cảnh báo khi kết thúc điều trị nhập quá 12 mã bệnh phụ'
|| CHR(13) || CHR(10) || ' - 1: Chặn'
|| CHR(13) || CHR(10) || ' - 2: Cảnh báo'
|| CHR(13) || CHR(10) || ' - Khác 1, 2: Không chặn, cảnh báo',
'01140',
',HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.TreatmentIcdEdit'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.IsCheckSubIcdExceedLimit');
COMMIT;