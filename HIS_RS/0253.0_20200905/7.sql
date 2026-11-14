WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.InterconnectionPrescription.SysConfig', null, 'Cấu hình lưu thông tin địa chỉ và mã liên thông đơn thuốc của viện. ' || CHR(13) || CHR(10) || 
'Giá trị có dạng <đường dẫn>|<mã liên thông của bệnh viện>'|| CHR(13) || CHR(10) || 
'Ví dụ: https://donthuocdientu.vn/|0122998', 'HIS.Desktop.Plugins.InterconnectionPrescription');

COMMIT;