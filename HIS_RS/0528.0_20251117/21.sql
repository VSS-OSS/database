UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình hệ thống khai báo api kiểm tra thông tuyến của cổng BHXH. Giá trị có dạng <api>|<Tên cán bộ>|<CCCD cán bộ>|<api lịch sử kcb>'|| CHR(13) || CHR(10) ||
'- api: api cần tích hợp để tra cứu thẻ BHYT' || CHR(13) || CHR(10) ||
'- Tên cán bộ: Tên cán bộ đăng ký quyền tra cứu thông tin (nếu có)' || CHR(13) || CHR(10) ||
'- CCCD cán bộ: CCCD của cán bộ đăng ký quyền tra cứu thông tin (nếu có)'
WHERE KEY = 'HIS.CHECK_HEIN_CARD.BHXH__API';
COMMIT;