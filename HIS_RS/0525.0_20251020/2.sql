UPDATE HIS_CONFIG
SET DESCRIPTION = 
    '1: Tự động hiển thị màn hình nhập thông tin chuyển tuyến trong trường hợp bệnh nhân có nhập loại đúng tuyến là "Hẹn khám".' || CHR(13) || CHR(10) ||
    '2: tự động hiển thị màn nhập số chuyển tuyến' || CHR(13) || CHR(10) ||
    '0: Không nhập'
WHERE KEY = 'HIS.Desktop.Plugins.Register.IsAutoShowTransferFormInCaseOfAppointment';
COMMIT;
