-- TK-653 (BV Nhan dan 115): canh bao nguoi benh duoi 16 tuoi khi tiep don (Tiep don 1, 2), ki-ot va sua thong tin benh nhan.
-- Cac che do (...WarningUnderAge.Mode) mac dinh 0 = tat, chi bat o vien co yeu cau.
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.Threshold',
       '16',
       '16',
       'TK-653 - Ngưỡng tuổi cảnh báo người bệnh dưới N tuổi khi tiếp đón (Tiếp đón 1, Tiếp đón 2), ki-ốt và sửa thông tin bệnh nhân.' || CHR(13) || CHR(10) ||
       '- Số nguyên dương: tuổi ngưỡng, người bệnh có tuổi nhỏ hơn giá trị này sẽ được kiểm tra cảnh báo (mặc định 16).' || CHR(13) || CHR(10) ||
       '- 0: Tắt toàn bộ tính năng.' || CHR(13) || CHR(10) ||
       'Chỉ có hiệu lực khi bật chế độ cảnh báo ở từng kênh (các key ...WarningUnderAge.Mode).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterExamKiosk,HIS.Desktop.Plugins.PatientUpdate,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.Threshold')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.Mode',
       '0',
       '0',
       'TK-653 - Chế độ cảnh báo người bệnh dưới ngưỡng tuổi khi lưu tiếp đón (Tiếp đón 2 và Tiếp đón 1):' || CHR(13) || CHR(10) ||
       '- 1: Cảnh báo xác nhận Có/Không (mặc định chọn Không). Chọn Không thì hủy lưu, đưa con trỏ về ô Ngày sinh.' || CHR(13) || CHR(10) ||
       '- 2: Chặn lưu, chỉ hiển thị thông báo.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 (mặc định 0): Như hiện tại, không cảnh báo.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.Mode')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Mode',
       '0',
       '0',
       'TK-653 - Chế độ cảnh báo người bệnh dưới ngưỡng tuổi trên ki-ốt đăng ký khám tự động (kiểm tra ngay sau khi tải thông tin người bệnh):' || CHR(13) || CHR(10) ||
       '- 1: Chỉ cảnh báo, có nút Tiếp tục để vẫn chọn phòng và đăng ký.' || CHR(13) || CHR(10) ||
       '- 2: Chặn đăng ký tự động, mời người bệnh đến quầy tiếp đón; đóng cảnh báo hoặc hết thời gian thì kết thúc phiên.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 (mặc định 0): Như hiện tại, không cảnh báo.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterExamKiosk,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Mode')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.PatientUpdate.WarningUnderAge.Mode',
       '0',
       '0',
       'TK-653 - Chế độ cảnh báo khi sửa ngày sinh người bệnh từ đủ ngưỡng tuổi về dưới ngưỡng tuổi (Sửa thông tin bệnh nhân):' || CHR(13) || CHR(10) ||
       '- 1: Cảnh báo xác nhận Có/Không (mặc định chọn Không).' || CHR(13) || CHR(10) ||
       '- 2: Chặn lưu.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 (mặc định 0): Như hiện tại, không cảnh báo.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.PatientUpdate,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PatientUpdate.WarningUnderAge.Mode')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.CalcMode',
       '1',
       '1',
       'TK-653 - Cách tính tuổi khi cảnh báo người bệnh dưới ngưỡng tuổi:' || CHR(13) || CHR(10) ||
       '- 2: Trừ năm dương lịch (năm đăng ký - năm sinh).' || CHR(13) || CHR(10) ||
       '- Khác 2 (mặc định 1): Có đủ ngày/tháng/năm sinh thì tính chính xác tới ngày sinh nhật; chỉ có năm sinh thì trừ năm.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterExamKiosk,HIS.Desktop.Plugins.PatientUpdate,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.CalcMode')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.IgnoreEmergency',
       '1',
       '1',
       'TK-653 - Bỏ qua cảnh báo người bệnh dưới ngưỡng tuổi khi tích Cấp cứu tại màn tiếp đón:' || CHR(13) || CHR(10) ||
       '- 0: Vẫn cảnh báo khi tích Cấp cứu.' || CHR(13) || CHR(10) ||
       '- Khác 0 (mặc định 1): Bỏ qua cảnh báo khi tích Cấp cứu.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.IgnoreEmergency')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.ExcludeRoomCodes',
       '',
       '',
       'TK-653 - Danh sách mã phòng khám (ROOM_CODE) được miễn cảnh báo người bệnh dưới ngưỡng tuổi khi tiếp đón, phân cách bằng dấu phẩy. Ví dụ: PK_MAT,PK_TMH.' || CHR(13) || CHR(10) ||
       'Có ít nhất một phòng khám đăng ký thuộc danh sách thì không cảnh báo. Để trống: không miễn phòng nào.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.ExcludeRoomCodes')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.RelativeInfoOption',
       '0',
       '0',
       'TK-653 - Kiểm tra thông tin người nhà khi tiếp đón người bệnh dưới ngưỡng tuổi (sau khi đã xác nhận cảnh báo tuổi):' || CHR(13) || CHR(10) ||
       '- 1: Nhắc (Có/Không) nếu chưa có họ tên hoặc số điện thoại người nhà.' || CHR(13) || CHR(10) ||
       '- 2: Bắt buộc nhập họ tên và số điện thoại người nhà.' || CHR(13) || CHR(10) ||
       '  (Họ tên lấy ở ô Bố, Mẹ hoặc Người nhà; màn Tiếp đón 1 không có ô SĐT người nhà nên chỉ kiểm tra họ tên.)' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 (mặc định 0): Không kiểm tra.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.RelativeInfoOption')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Message',
       '',
       '',
       'TK-653 - Nội dung thông báo trên ki-ốt khi người bệnh dưới ngưỡng tuổi. Hỗ trợ {PATIENT_NAME}, {DOB}, {AGE}, {THRESHOLD}; \n để xuống dòng.' || CHR(13) || CHR(10) ||
       'Để trống: dùng nội dung mặc định (mời người bệnh cùng người giám hộ đến Quầy tiếp đón Khoa Khám bệnh).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterExamKiosk,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Message')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.AutoCloseSec',
       '15',
       '15',
       'TK-653 - Số giây tự động đóng hộp thoại cảnh báo người bệnh dưới ngưỡng tuổi trên ki-ốt (mặc định 15).' || CHR(13) || CHR(10) ||
       'Hết thời gian được xử lý như bấm Đóng: kết thúc phiên, quay về màn hình chờ.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterExamKiosk,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.AutoCloseSec')
/
