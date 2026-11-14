UPDATE HIS_CONFIG
SET DESCRIPTION = DESCRIPTION || CHR(13) || CHR(10) ||
'- 5: Sắp xếp theo nếu là thuốc thì lên đầu, cùng là thuốc thì sắp xếp theo thứ tự hiển thị của loại thuốc tăng dần, nếu cùng thứ tự hiển thị của loại thuốc thì sắp xếp theo tên thuốc tăng dần.'
WHERE KEY = 'HIS.Desktop.Plugins.AggrExpMest.OderOption';
COMMIT;
