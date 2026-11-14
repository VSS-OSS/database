UPDATE HIS_CONFIG SET DESCRIPTION ='Cấu hình tự động chọn phòng xử lý theo phòng trước đó bệnh nhân đã xử lý khi bác sĩ không chọn phòng' || CHR(13) || CHR(10) ||
'- 1: Ưu tiên chọn phòng xử lý theo phòng trước đó bệnh nhân đã làm.' || CHR(13) || CHR(10) ||
'- 2: Phòng xử lý chính xác theo phòng xử lý trước đó của dịch vụ.' || CHR(13) || CHR(10) ||
'- Khác 1,2: không ưu tiên'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.ASSIGN_ROOM_BY_EXECUTED';