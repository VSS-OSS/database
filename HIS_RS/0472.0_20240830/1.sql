UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cảnh báo thời gian hẹn trả kết quả tại chức năng Kết nối xét nghiệm và Trả kết quả vi sinh.'
|| CHR(13) || CHR(10) || 'Giá trị là số phút tính từ thời điểm hiện tại đến gian hẹn trả sẽ hiển thị cảnh báo'
WHERE KEY = 'HIS.Desktop.Plugins.ConnectionTest__ReturnResultWarningTime';
COMMIT;