INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.ProcessTimeMustBeLessThanMaxTotalProcessTime','',
'Cấu hình tùy chọn chặn, cảnh báo khi tổng thời gian xử lý lớn hơn thời gian được cấu hình.'|| CHR(13) || CHR(10) ||
'- 1: Chặn.' || CHR(13) || CHR(10) ||
'- 2: Cảnh báo' || CHR(13) || CHR(10) ||
'- 0: không chặn.',
'HIS.Desktop.Plugins.ServiceExecute');
commit;