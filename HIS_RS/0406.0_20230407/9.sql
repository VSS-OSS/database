INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentList.UnlockConditionOption',
'',
'Tùy chọn điều kiện khóa, mở khóa ở hồ sơ điều trị'|| CHR(13) || CHR(10) ||
'- 1: Với hồ sơ điều trị có diện điều trị là khám thì chỉ cho phép mở kết thúc điều trị tại phòng kết thúc điều trị. Các diện điều trị khác cho phép mở kết thúc điều trị tại khoa bệnh nhân đang ở' || CHR(13) || CHR(10) ||
'- Khác 1: cho phép mở kết thúc điều trị tại khoa bệnh nhân đang ở',
'01042',
'HIS.Desktop.Plugins.TreatmentList'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentList.UnlockConditionOption');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.CheckIcdWhenSave',
'2',
'Có kiểm tra thông tin chẩn đoán(ICD 10) khi lưu xử lý hay không'|| CHR(13) || CHR(10) ||
'- 1: Kiểm tra và hiển thị cảnh báo' || CHR(13) || CHR(10) ||
'- 2: Kiểm tra và chặn' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không kiểm tra',
'01043',
'HIS.Desktop.Plugins.ServiceReqUpdateInstruction,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.CheckIcdWhenSave');

COMMIT;