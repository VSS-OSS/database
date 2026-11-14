WHENEVER SQLERROR EXIT FAILURE



UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn mặc định lấy thời gian bắt đầu bằng thời gian y lệnh đối với y lệnh PTTT: '|| CHR(13) || CHR(10) || 
'0 - Không lấy.'|| CHR(13) || CHR(10) || 
'1 - Chỉ lấy cho loại là thủ thuật.'|| CHR(13) || CHR(10) || 
'2 - Lấy cho loại phẫu thuật và thủ thuật.'|| CHR(13) || CHR(10) || 
'3 - Lấy thời gian hiện tại cho loại phẫu thuật và thủ thuật.'|| CHR(13) || CHR(10) || 
'Mặc định 0.' 
WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.TakeIntrucionTimeByServiceReq';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.FINISH.BLOCK_APPOINTMENT','0',
'Tùy chọn có chặn hẹn khám với bệnh nhân BHYT: '|| CHR(13) || CHR(10) || 
'1 - Chặn với bệnh nhân BHYT trái tuyến hoặc ngày hẹn khám > hạn thẻ đến. '|| CHR(13) || CHR(10) || 
'0 - Không chặn. '|| CHR(13) || CHR(10) || 
'Mặc định 0.');