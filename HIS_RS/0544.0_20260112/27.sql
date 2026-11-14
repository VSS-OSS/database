UPDATE HIS_CONFIG 
SET DESCRIPTION = 'Cấu hình tích hợp hệ thống kiểm tra đơn thuốc:'|| CHR(13) || CHR(10) ||
'1 - Kiểm tra đơn thuốc theo cấu hình MOS.HIS_DRUG_INTERVENTION.CONNECTION_INFO'|| CHR(13) || CHR(10) ||
'2 - Kiểm tra đơn thuốc bằng hệ thống MIMS'|| CHR(13) || CHR(10) ||
'Khác  - Không kết nối'
WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.ConnectDrugInterventionInfo';
commit;