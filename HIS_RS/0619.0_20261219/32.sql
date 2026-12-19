-- vCong60263: 2 khoa cau hinh cho Nhat ky gui XML 130

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.XML130_SAVE_SEND_LOG', '0',
'Ghi nhật ký gửi XML 130 lên Cổng giám định bảo hiểm y tế.' || CHR(13) || CHR(10) ||
'1: Mỗi lần gửi (tự động theo lịch hoặc cán bộ gửi tay) đều ghi một dòng vào bảng HIS_TREATMENT_XML_LOG; màn hình Xuất XML 130 hiện nút Nhật ký.' || CHR(13) || CHR(10) ||
'Khác 1: Không ghi dòng nào, ẩn nút Nhật ký.',
(SELECT LPAD(TO_CHAR(NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(CONFIG_CODE,'^\d+$'))),0)+1),5,'0') FROM HIS_CONFIG), 'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL -- giu FROM DUAL, khong doi thanh FROM HIS_CONFIG
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.XML130_SAVE_SEND_LOG');
COMMIT;

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.XML130_SEND_LOG_KEEP_DAYS', '90',
'Số ngày giữ lại dòng nhật ký gửi XML 130.' || CHR(13) || CHR(10) ||
'Dòng có thời điểm gửi cũ hơn mốc này sẽ bị dọn (xóa mềm IS_DELETE = 1), không còn hiện ở màn hình Nhật ký.' || CHR(13) || CHR(10) ||
'Để trống hoặc không hợp lệ: 90 ngày. Nhỏ hơn 7 thì tự nâng lên 7 để không dọn nhầm dữ liệu vừa ghi.',
(SELECT LPAD(TO_CHAR(NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(CONFIG_CODE,'^\d+$'))),0)+1),5,'0') FROM HIS_CONFIG), 'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL -- giu FROM DUAL, khong doi thanh FROM HIS_CONFIG
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.XML130_SEND_LOG_KEEP_DAYS');
COMMIT;
