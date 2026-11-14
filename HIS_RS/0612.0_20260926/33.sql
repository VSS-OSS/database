INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.SessionTimeout', '',
'Cấu hình sau khoảng thời gian không có hoạt động, phiên làm việc của người dùng sẽ tự động kết thúc, buộc người dùng phải đăng nhập lại để tiếp tục sử dụng hệ thống. Giá trị key là số phút treo máy (người dùng rời khỏi máy tính)','00031', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.SessionTimeout');
COMMIT;