UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Cảnh báo và tự động xóa văn bản ký khi sửa/xóa y lệnh'|| CHR(13) || CHR(10) ||
'- 0: Không cảnh báo'
WHERE KEY = 'HIS.Desktop.Plugins.ServiceReqList.AutoDeleteEmrDocumentWhenEditReq';
COMMIT;