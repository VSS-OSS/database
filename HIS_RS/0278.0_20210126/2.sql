INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.DESKTOP.VVN_KYC.IS_USING_RECOGNITION', 'Có sửa dụng công nghệ nhân diện ảnh để lấy thông tin từ ảnh CMND/CCCD hay không.'|| CHR(13) || CHR(10) || 
'- 1: Có.'|| CHR(13) || CHR(10) || 
'- 0: Không.'|| CHR(13) || CHR(10) || 
'- Mặc định 0','0', 'HIS.Desktop.Plugins.RegisterV2');

Commit;