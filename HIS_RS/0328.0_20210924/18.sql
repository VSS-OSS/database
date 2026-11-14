INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.NUM_ORDER_ISSUE_OPTION', '1', 'Tùy chọn cấp số thứ tự khám'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'1: Tự động cấp số thứ tự khám tăng dần theo phòng. Bệnh nhân đăng ký trước sẽ có số thứ tự nhỏ hơn.'
|| CHR(13) || CHR(10) ||
'2: Áp dụng cấp số thứ tự khám theo từng khoảng thời gian. Bệnh nhân chọn khoảng thời gian nào thì sẽ được cấp STT tương ứng với khoảng thời gian đó. Trong một phòng, một khoảng thời gian chỉ cho phép đăng ký 1 người. Trong trường hợp người dùng không chọn khoảng thời gian thì hệ thống sẽ tự động chọn khoảng thời gian nhỏ nhất và đang còn trống để cấp STT.'
, 'HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.TreatmentFinish');

commit;