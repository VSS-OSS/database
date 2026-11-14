INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.ASSIGN_ROOM_BY_PATIENT_TYPE', '', 
'Cấu hình tự động chọn phòng xử lý theo đối tượng thanh toán sử dụng thiết lập phòng xử lý - đối tượng bệnh nhân'
|| CHR(13) || CHR(10) || ' - 1: Áp dụng thiết lập'
|| CHR(13) || CHR(10) || ' - Khác 1: Không áp dụng',
'01125',
'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.ASSIGN_ROOM_BY_PATIENT_TYPE');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'XML.EXPORT.130.XML3.MA_MAY_OPTION', '', 
'Cấu hình khai báo cách tạo dữ liệu XML130: XML3 MA_MAY theo từng máy (Mã nhóm máy.Mã nguồn mua.Mã CS KCB.Số serial) mà không ghép Số serial như hệ nhiều máy'
|| CHR(13) || CHR(10) || ' - 1: Lấy theo từng máy Mã nhóm máy.Mã nguồn mua.Mã CS KCB.Số serial ngăn cách bởi dấu ;'
|| CHR(13) || CHR(10) || ' - Khác 1: Lấy một Mã nhóm máy.Mã nguồn mua.Mã CS KCB bất kỳ và ghép số serial của các máy lại ngăn cách bởi ; (mặc định)',
'01126',
'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'XML.EXPORT.130.XML3.MA_MAY_OPTION');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.BED_TIME_OPTION', '', 
'Tùy chọn thời gian bắt đầu và thời gian kết quả của dịch vụ giường'
|| CHR(13) || CHR(10) || ' - 1: Lấy theo thời gian dịch vụ giường.'
|| CHR(13) || CHR(10) || ' - Khác 1: Lấy theo thời gian y lệnh của dịch vụ tiếp theo.',
'01127',
'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.BED_TIME_OPTION');
COMMIT;