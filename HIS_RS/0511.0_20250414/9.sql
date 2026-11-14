UPDATE HIS_CONFIG SET DESCRIPTION = 'Cho phép lấy lại thông tin chương trình khi tiếp đón bệnh nhân cũ hay không'  || CHR(13) || CHR(10) ||
'1- cho phép' || CHR(13) || CHR(10) ||
'Khác 1- không cho phép'
WHERE KEY  = 'HIS.Desktop.Plugins.RegisterV2.IsAllowProgramPatientOld';
COMMIT; 