UPDATE HIS_CONFIG
SET DESCRIPTION =
'Nhập viện tại tab Xử trí khám: cách chọn Mã đối tượng KCB khi chọn Diện điều trị / tích Cấp cứu.' || CHR(13) || CHR(10) ||
'1 - Tra danh mục Đối tượng KCB chỉ theo ô Cấp cứu + Diện điều trị + Mã CSKCB ban đầu (bỏ qua Tuyến và Trường hợp của hồ sơ); có thông báo xác nhận khi Lưu mà mã thay đổi' || CHR(13) || CHR(10) ||
'2 - Tra như giá trị 1 nhưng tự động cập nhật, không thông báo' || CHR(13) || CHR(10) ||
'Khác 1, 2 (hoặc để trống) - Tra như cũ: Tuyến và Trường hợp của hồ sơ phải trùng khít với dòng danh mục; không thông báo',
MODULE_LINKS = 'HIS.Desktop.Plugins.ExamServiceReqExecute'
WHERE KEY = 'HIS.Desktop.Plugins.Hospitalize.HeinPatientTypeCodeLookupOption';