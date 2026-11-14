INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Library.Bordereau.Mps.321.NotIncludeIsExpend','',('Cấu hình hệ thống có bỏ cac dịch vụ là hao phí hay không' || CHR(13) || CHR(10) ||
' 1: Không hiển thị các dịch vụ hao phí' || CHR(13) || CHR(10) ||
' Khác 1: có hiển thị'),'HIS.Desktop.Plugins.Bordereau');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.STORE_MEDI_RECORD_BY_PROGRAM_INCASE_OF_TEMPORARY_FINISHING', '0', ('Cấu hình cho phép tạo bệnh án và sinh số lưu trữ trong trường hợp kết thúc điều trị sử dụng tính năng "Lưu tạm" hay không'|| CHR(13) || CHR(10) ||
'1: Cho phép'|| CHR(13) || CHR(10) ||
'Khác 1: Không cho phép'
), 'HIS.Desktop.Plugins.TreatmentFinish');

COMMIT;