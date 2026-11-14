INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.Hospitalize.HeinPatientTypeCodeLookupOption',
'',
'Nhập viện tại tab Xử trí khám: cách chọn Mã đối tượng KCB từ danh mục Đối tượng KCB khi chọn Diện điều trị / tích Cấp cứu.' || CHR(13) || CHR(10) ||
'1 - Tra chuẩn theo danh mục: cột để trống trên danh mục = áp dụng mọi giá trị (Tuyến, Trường hợp, Diện điều trị, Mã CSKCB ban đầu); nhiều dòng cùng khớp thì dòng khai cụ thể hơn được chọn; ô Cấp cứu trên form tham gia xét Trường hợp' || CHR(13) || CHR(10) ||
'Khác 1 - Tra như cũ: Tuyến và Trường hợp của hồ sơ phải trùng khít với dòng danh mục',
'01471',
'HIS.Desktop.Plugins.ExamServiceReqExecute'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.Hospitalize.HeinPatientTypeCodeLookupOption'
);