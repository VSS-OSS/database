INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE) VALUES ('MOS.HIS_TRANSFUSION_SUM.ALLOW_UPDATING_AFTER_LOCKING_TREATMENT','','',
'- 1: Cho phép thêm/sửa/xóa thông tin phiếu truyền dịch sau khi hồ sơ đã khóa. '  || CHR(13) || CHR(10) ||
'- 0: Không cho phép','HIS.Desktop.Plugins.InfusionSumByTreatment',1003);

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.WarningUnfinishedServiceOption','','',
'Cảnh báo đối với y lệnh dịch vụ chưa hoàn thành khi áp dụng cấu hình “Không bắt buộc hoàn thành” ở danh mục dịch vụ kỹ thuật '  || CHR(13) || CHR(10) ||
'- 1: Cảnh báo với tất cả y lệnh. '  || CHR(13) || CHR(10) ||
'- 2: Chỉ cảnh báo với y lệnh có đối tượng thanh toán là BHYT. '  || CHR(13) || CHR(10) ||
'- 0 hoặc giá trị khác: Không cảnh báo','HIS.Desktop.Plugins.TreatmentFinish',1004);