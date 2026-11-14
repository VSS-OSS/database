INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.ServiceReq.PrintCurrentNumOrder', '0', 
'Tùy chọn in số thứ tự hiện tại đang được xử lý tại phòng khám/CLS'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Cho phép lấy thông tin STT lớn nhất không phải "ưu tiên" và có trạng thái "đang xử lý" tại phòng thực hiện lên các phiếu chỉ định' || CHR(13) || CHR(10) ||
'- Khác 1: Không xử lý', '01019',  'HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.ServiceReq.PrintCurrentNumOrder');

COMMIT;