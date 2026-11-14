INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.InterconnectionPrescription.ClientAppConfig', '',
'Mô tả:'|| CHR(13) || CHR(10) ||
'Cấu hình lưu thông tin địa chỉ và app-name, app-key và thông tin cơ sở cung ứng để liên thông đơn thuốc của viện.' || CHR(13) || CHR(10) ||
'Giá trị có dạng <Địa chỉ web>|<App-Key>|<App-Name>|<Mã cơ sở cung ứng>|<Tên cơ sở cung ứng>|<Số điện thoại cơ sở cung ứng>|<Địa chỉ cơ sở cung ứng>'|| CHR(13) || CHR(10) ||
'Ví dụ: https://donthuocquocgia.vn/|Ytethongminh|tJ6WoG00ZSV4XD4hihJfcuohLfNUwkZ2pWajvF7eQ9bHCLLzj1BqwjYjQbrQ|3834|Nhà thuốc bệnh viện|0986372538|Hà Đông, Hà Nội', '01235',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.InterconnectionPrescription.ClientAppConfig');
COMMIT;