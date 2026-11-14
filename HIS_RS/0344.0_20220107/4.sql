INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ExpMestDepaCreate.IsRequiredReason',
'Cấu hình bắt buộc chọn lý do xuất ở màn hình xuất hao phí khoa phòng' || CHR(13) || CHR(10) ||
'- 1- Bắt buộc' || CHR(13) || CHR(10) ||
'- Khác 1 - không bắt buộc');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ImpMestCreate.AllowDuplicate',
'Cấu hình có cho phép nhập thuốc/vật tư cùng loại hay không' || CHR(13) || CHR(10) ||
'- 1: có' || CHR(13) || CHR(10) ||
'- Khác 1: không');

COMMIT;
