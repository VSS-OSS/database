INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.PACS.INSTRUCTION_NOTE.OPTION', '',
'Nơi đặt ghi chú chỉ định (HIS_SERE_SERV_EXT.INSTRUCTION_NOTE) trong bản tin FHIR gửi sang PACS.' || CHR(13) || CHR(10) ||
'0 hoặc để trống: gửi riêng ở phần tử serviceRequest.note (mặc định, giữ như cũ)' || CHR(13) || CHR(10) ||
'1: ghép vào cuối serviceRequest.reasonCode[0].text, ngăn cách bằng " \n " giống chẩn đoán phụ, KHÔNG gửi phần tử note nữa. Đặt giá trị này khi PACS không đọc phần tử note.' || CHR(13) || CHR(10) ||
'Giá trị khác 1 đều được hiểu là 0.' || CHR(13) || CHR(10) ||
'Chỉ có tác dụng khi MOS.PACS.INTEGRATE_OPTION = 3 (PACS chuẩn FHIR - Bách Khoa).', '01392', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PACS.INSTRUCTION_NOTE.OPTION');
COMMIT;
