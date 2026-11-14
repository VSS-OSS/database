INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.LOOKUP_URL', '',
'URL cổng tra cứu cho nút "Xem chi tiết".'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng: ' || CHR(13) || CHR(10) ||
'<MÃ_NCC>=<URL> phân tách bằng |' || CHR(13) || CHR(10) ||
'Ví dụ: VNPT=https://benhvienquan7-tt78.vnpt-invoice.com.vn|SODR=http://0305306948.easyinvoice.com.vn/', '01347',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.LOOKUP_URL');