UPDATE HIS_CONFIG
SET DESCRIPTION =
'Nhập viện tại tab Xử trí khám: cách chọn Mã đối tượng KCB khi chọn Diện điều trị / tích Cấp cứu.' || CHR(13) || CHR(10) ||
'1 - Tra danh mục Đối tượng KCB chỉ theo ô Cấp cứu + Diện điều trị + Mã CSKCB ban đầu (bỏ qua Tuyến và Trường hợp của hồ sơ); khi ô mã tự đổi sang mã khác thì hỏi xác nhận ngay' || CHR(13) || CHR(10) ||
'2 - Tra như giá trị 1 nhưng tự động đổi mã, không hỏi' || CHR(13) || CHR(10) ||
'Khác 1, 2 (hoặc để trống) - Giữ nguyên cách tra cũ, không hỏi'
WHERE KEY = 'HIS.Desktop.Plugins.Hospitalize.HeinPatientTypeCodeLookupOption';

COMMIT;