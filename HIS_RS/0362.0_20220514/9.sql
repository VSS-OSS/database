INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_TREATMENT.ALLOW_DELETING_IF_EXIST_SERVICE_REQ','',
'- 1: Cấu hình cho phép xóa hồ sơ điều trị trong trường hợp có tồn tại y lệnh dịch vụ ở trạng thái yêu cầu.Khi xóa hồ sơ sẽ thực hiện xóa y lệnh dịch vụ của bệnh nhân. '|| CHR(13) || CHR(10) ||
'- Khác 1. Không cho phép',
'HIS.Desktop.Plugins.TreatmentList');

update his_config set description = 
'- 1: Có. Nếu là khám chính thì disable radio “Hoàn thành khám”. Nếu là khám phụ thì disable radio “Nhập viện” và “Kết thúc điều trị'|| CHR(13) || CHR(10) || 
'- 2: Có. Nếu là khám chính thì Enable radio “Hoàn thành khám”, Disable “Kết thúc điều trị” với diện điều trị Nội trú, ngược lại thì disable radio “Hoàn thành khám”, enable “Kết thúc điều trị”. Nếu là khám phụ thì disable radio “Nhập viện” và “Kết thúc điều trị. '|| CHR(13) || CHR(10) ||
'- Khác 1,2: Không.'
where key = 'HIS.Desktop.Plugins.ExamServiceReqExecute.EnableByExamType';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_SERVISE_REQ.ALLOW_PROCESSING_TEST_SERVICE_REQ_WHEN_APPROVE_BLOOD','',
'Cho phép xử lý trả kết quả xét nghiệm khi thực hiện duyệt máu hay không ' || CHR(13) || CHR(10) ||
'- 1: Cho phép nhập thông tin kết quả xét nghiệm khi duyệt máu. Đồng thời, cho phép tự động hủy hoàn thành y lệnh xét nghiệm trong trường hợp hủy duyệt máu.' || CHR(13) || CHR(10) ||
'- Khác 1:Không cho phép nhập thông tin kết quả xét nghiệm khi duyệt máu và cũng không tự động hủy hoàn thành y lệnh xét nghiệm trong trường hợp hủy duyệt máu.' ,
'HIS.Desktop.Plugins.BrowseExportTicket');
commit;