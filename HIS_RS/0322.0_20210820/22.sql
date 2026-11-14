INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) 
VALUES ('HIS.Desktop.Plugins.TrackingCreate.IsMineCheckedByDefault', '0', 'Tùy chọn cho phép mặc định check vào checkbox "Tôi chỉ định" trong chức năng Tạo/sửa tờ điều trị' || CHR(13) || CHR(10) ||
'1 - Mặc định check vào checkbox "Tôi chỉ định"' || CHR(13) || CHR(10) ||
'Khác 1 - Không mặc định check.', 'HIS.Desktop.Plugins.TrackingCreate');


UPDATE HIS_CONFIG SET DESCRIPTION = '-1: Tự động làm tròn căn cứ theo đơn vị quy đổi. Trong trường hợp kê thuốc/vật tư theo đơn vị quy đổi và tỷ lệ quy đổi > 1 , thì tự động làm tròn để tính ra số lượng theo đơn vị gốc luôn là số nguyên.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || '-0: Không tự động' WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionPK.IsAutoRoundUpByConvertUnitRatio';

commit;
