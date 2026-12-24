-- TK-653 (BV Nhan dan 115): canh bao nguoi benh duoi 16 tuoi o Tiep don 2, Tiep don ban cu, Ki-ot va Sua thong tin benh nhan.
-- Them 14 khoa cau hinh, cac che do mac dinh tat. BV 115 dat sau khi nang cap may tram va MOS:
--   HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.Mode = 1, HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Mode = 2.
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.Threshold',
       '16',
       '16',
       'TK-653 - Ngưỡng tuổi N: cảnh báo người bệnh dưới N tuổi khi tiếp đón, đăng ký ở Ki-ốt và sửa thông tin bệnh nhân.' || CHR(13) || CHR(10) ||
       '- Số nguyên dương: ngưỡng tuổi (mặc định 16). Đúng N tuổi thì không cảnh báo.' || CHR(13) || CHR(10) ||
       '- Từ 0 trở xuống: tắt mọi cảnh báo.',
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
       'TK-653 - Cảnh báo người bệnh dưới ngưỡng tuổi khi lưu ở Tiếp đón 2:' || CHR(13) || CHR(10) ||
       '- 1: Hỏi Có/Không trước khi lưu.' || CHR(13) || CHR(10) ||
       '- 2: Chặn lưu.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2: Không cảnh báo (như hiện tại).',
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
       'TK-653 - Cảnh báo người bệnh dưới ngưỡng tuổi ở Ki-ốt đăng ký khám:' || CHR(13) || CHR(10) ||
       '- 1: Chỉ cảnh báo, người bệnh bấm Tiếp tục thì vẫn chọn phòng và đăng ký được.' || CHR(13) || CHR(10) ||
       '- 2: Chặn đăng ký, mời ra quầy tiếp đón. Máy chủ MOS cũng từ chối lượt đăng ký từ Ki-ốt.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2: Không cảnh báo (như hiện tại).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterExamKiosk,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Mode')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.CalcMode',
       '1',
       '1',
       'TK-653 - Cách tính tuổi để cảnh báo:' || CHR(13) || CHR(10) ||
       '- 1: Theo ngày sinh nhật; người chỉ có năm sinh thì lấy năm đăng ký trừ năm sinh.' || CHR(13) || CHR(10) ||
       '- 2: Luôn lấy năm đăng ký trừ năm sinh.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2: như 1.',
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
       'TK-653 - Bỏ qua cảnh báo dưới ngưỡng tuổi khi tích ô Cấp cứu:' || CHR(13) || CHR(10) ||
       '- 0: Vẫn cảnh báo.' || CHR(13) || CHR(10) ||
       '- Khác 0: Bỏ qua.',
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
       'TK-653 - Mã phòng khám (EXECUTE_ROOM_CODE, mã hiện ở ô Phòng của màn Tiếp đón) được miễn cảnh báo dưới ngưỡng tuổi, cách nhau dấu phẩy. Ví dụ: 215,P101.' || CHR(13) || CHR(10) ||
       'Chọn nhiều phòng thì chỉ miễn khi tất cả các phòng đều nằm trong danh sách. Để trống: không miễn phòng nào.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.ExcludeRoomCodes')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.Message',
       '',
       '',
       'TK-653 - Nội dung thông báo ở Ki-ốt khi người bệnh dưới ngưỡng tuổi. {PATIENT_NAME}, {DOB}, {AGE} được thay bằng họ tên, ngày sinh, số tuổi.' || CHR(13) || CHR(10) ||
       'Để trống: dùng câu mẫu có sẵn.',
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
       'TK-653 - Số giây không chạm thì tự đóng hộp cảnh báo ở Ki-ốt và về màn chờ. Không phải số dương thì dùng 15.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterExamKiosk,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.AutoCloseSec')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.RemindBeforePrint',
       '0',
       '0',
       'TK-653 - Ở chế độ chỉ cảnh báo của Ki-ốt (Mode = 1), nhắc lại một lần ngay trước khi gửi đăng ký và in phiếu:' || CHR(13) || CHR(10) ||
       '- 1: Có nhắc lại.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không nhắc lại.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterExamKiosk,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.WarningUnderAge.RemindBeforePrint')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.LogConfirm',
       '0',
       '0',
       'TK-653 - Ghi vào Nhật ký tác động khi người dùng chọn Có và lưu thành công người bệnh dưới ngưỡng tuổi ở Tiếp đón 2:' || CHR(13) || CHR(10) ||
       '- 1: Ghi tài khoản, thời gian, mã BN, mã điều trị, ngày sinh, tuổi.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không ghi.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.LogConfirm')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.RelativeOption',
       '0',
       '0',
       'TK-653 - Kiểm tra thông tin người nhà của người bệnh dưới ngưỡng tuổi ở Tiếp đón 2, sau khi chọn Có ở hộp cảnh báo. Đã có tên Bố hoặc Mẹ thì coi như đủ Họ tên và Quan hệ:' || CHR(13) || CHR(10) ||
       '- 1: Nhắc khi thiếu Họ tên, Quan hệ hoặc SĐT, vẫn cho lưu.' || CHR(13) || CHR(10) ||
       '- 2: Bắt buộc có Họ tên và SĐT mới lưu được.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2: Không kiểm tra.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.RelativeOption')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Register.WarningUnderAge.ApplyRegisterV1',
       '0',
       '0',
       'TK-653 - Cảnh báo người bệnh dưới ngưỡng tuổi ở cả màn Tiếp đón bản cũ (hỏi hay chặn theo khóa HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.Mode):' || CHR(13) || CHR(10) ||
       '- 1: Có.' || CHR(13) || CHR(10) ||
       '- Khác 1: Màn Tiếp đón bản cũ như hiện tại.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningUnderAge.ApplyRegisterV1')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.PatientUpdate.WarningUnderAge.Apply',
       '0',
       '0',
       'TK-653 - Hỏi Có/Không khi sửa ngày sinh người bệnh về dưới ngưỡng tuổi ở màn Sửa thông tin bệnh nhân:' || CHR(13) || CHR(10) ||
       '- 1: Có hỏi.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không hỏi (như hiện tại).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.PatientUpdate,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PatientUpdate.WarningUnderAge.Apply')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.ServerCheck',
       '0',
       '0',
       'TK-653 - Máy chủ MOS kiểm tuổi khi lưu tiếp đón từ quầy, chỉ dùng khi HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.Mode = 2:' || CHR(13) || CHR(10) ||
       '- 1: Từ chối người dưới ngưỡng tuổi gửi từ Tiếp đón 2, và từ Tiếp đón bản cũ khi ApplyRegisterV1 = 1.' || CHR(13) || CHR(10) ||
       '- 2: Như 1, thêm mọi yêu cầu không cho biết màn gửi (máy trạm chưa nâng cấp, nhập từ tệp).' || CHR(13) || CHR(10) ||
       '- Khác 1, 2: Máy chủ không kiểm.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       ',HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.WarningUnderAge.ServerCheck')
/
