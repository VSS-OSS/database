INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.ExecuteRoom.NumberExamBhytInDay','1',('Cấu hình tính số lượt khám BHYT của bác sĩ:' || CHR(13) || CHR(10) ||
' 1: Tính số lượt khám của bác sĩ khi bắt đầu xử lý khám. ' || CHR(13) || CHR(10) ||
' 2: Tính số lượt khám của bác sĩ khi bệnh nhân kết thúc điều trị.'),'HIS.Desktop.Plugins.ExamServiceReqExecute');

commit;