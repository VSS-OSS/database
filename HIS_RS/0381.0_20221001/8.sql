UPDATE HIS_CONFIG 
SET DESCRIPTION = 
'Màn hình tiếp đón: Bắt buộc nhập số điện thoại hay không'  || CHR(13) || CHR(10) || 
'1 - Bắt buộc'  || CHR(13) || CHR(10) || 
'2 - Cảnh báo'  || CHR(13) || CHR(10) || 
'Khác 1, 2 - Không bắt buộc, không cảnh báo',
VALUE = 2
WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.PhoneRequired';