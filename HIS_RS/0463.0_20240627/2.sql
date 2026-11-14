INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.CHECK_HEIN_CARD.BHXH__API', 'api/egw/KQNhanLichSuKCB2019||', 
'Cấu hình hệ thống khai báo api kiểm tra thông tuyến của cổng BHXH. Giá trị có dạng <api>|<Tên cán bộ>|<cccd cán bộ>' 
|| CHR(13) || CHR(10) || '  - Api: Phần tên api cần tích hợp'
|| CHR(13) || CHR(10) || '  - Tên cán bộ: Tên cán bộ đăng ký quyền tra cứu thông tịn(nếu có)'
|| CHR(13) || CHR(10) || '  - cccd cán bộ: CCCD của cán bộ đăng ký quyền tra cứu thông tịn(nếu có)'
|| CHR(13) || CHR(10) || 'Ví dụ: api/egw/KQNhanLichSuKCB2024|Nguyễn Văn A|030181xxxxxx', '01111',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.CHECK_HEIN_CARD.BHXH__API');
COMMIT;