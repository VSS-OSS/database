update his_config set description = 'Khi lưu thành công hoàn ứng dịch vụ -> Tự động cập nhật là không thực hiện:'|| CHR(13) || CHR(10) || 
'- 1: Đối với các dịch vụ kỹ thuật.'|| CHR(13) || CHR(10) || 
'- 2: Tất cả dịch vụ kỹ thuật và Thuốc/vật tư.'
where key = 'MOS.HIS_SERE_SERV.AUTO_SET_NO_EXECUTE_FOR_REPAY';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.ACS_USER.AUTO_CREATE.ROLE_DEFAULT', null, 
'Cấu hình mã vai trò khi tạo tài khoản đăng nhập vào hệ thống his web', null);

COMMIT;