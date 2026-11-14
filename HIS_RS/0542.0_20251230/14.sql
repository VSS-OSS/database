UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Cấu hình lưu thông tin địa chỉ và mã liên thông đơn thuốc của viện.' || CHR(13) || CHR(10) ||
    'Giá trị có dạng <Địa chỉ web>|<mã liên thông của bệnh viện>|<mật khẩu>' || CHR(13) || CHR(10) ||
    'Ví dụ: https://api.donthuocquocgia.vn/|0122095|GjZBOQeqaH'
WHERE KEY = 'HIS.Desktop.Plugins.InterconnectionPrescription.SysConfig';
COMMIT;