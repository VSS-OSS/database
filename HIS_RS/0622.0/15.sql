-- Viec TK-651 (BV Nhan Dan 115): Man Vien phi hien so dich vu ky thuat da hoan thanh.
-- Them 7 khoa cau hinh cua man Vien phi, tat ca mac dinh tat (man giu nguyen nhu hien nay).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ShowExecuteServiceCountOption',
       '0',
       '0',
       'Hiển thị số dịch vụ kỹ thuật đã hoàn thành ở màn Viện phí.' || CHR(13) || CHR(10) ||
       '- 0: Tắt toàn bộ tính năng, màn hình như hiện nay.' || CHR(13) || CHR(10) ||
       '- 1: Hiện nhãn "Số lượng dịch vụ thực hiện: XX/YY hoàn thành" cho mọi hồ sơ.' || CHR(13) || CHR(10) ||
       '- 2: Chỉ hiện với hồ sơ ngoại trú (diện Khám, Điều trị ngoại trú).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ShowExecuteServiceCountOption');

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.ServiceTypeCodes',
       'XN,HA,SA,NS,CN,PT,TT,PH,GB',
       'XN,HA,SA,NS,CN,PT,TT,PH,GB',
       'Mã loại dịch vụ được tính là dịch vụ kỹ thuật ở màn Viện phí, cách nhau bằng dấu phẩy.' || CHR(13) || CHR(10) ||
       'Mặc định: XN xét nghiệm, HA chẩn đoán hình ảnh, SA siêu âm, NS nội soi, CN thăm dò chức năng, PT phẫu thuật thủ thuật, TT tiêm truyền, PH phục hồi chức năng, GB giải phẫu bệnh.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.ServiceTypeCodes');

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.CountMode',
       '1',
       '1',
       'Cách đếm dịch vụ kỹ thuật ở màn Viện phí.' || CHR(13) || CHR(10) ||
       '- 1: Đếm số dòng dịch vụ.' || CHR(13) || CHR(10) ||
       '- 2: Cộng số lượng của các dòng, làm tròn số nguyên.' || CHR(13) || CHR(10) ||
       '- 3: Đếm số y lệnh.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.CountMode');

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.WarnBeforeLockFee',
       '0',
       '0',
       'Hỏi lại khi khóa viện phí mà hồ sơ còn dịch vụ kỹ thuật chưa hoàn thành.' || CHR(13) || CHR(10) ||
       '- 1: Có hỏi, chọn Không thì dừng, chọn Có thì mở màn Khóa viện phí như hiện nay (không chặn cứng).' || CHR(13) || CHR(10) ||
       '- Khác 1: Không hỏi (như hiện tại).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.WarnBeforeLockFee');

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.ShowTreatmentColumn',
       '0',
       '0',
       'Hiện cột "DVKT (XX/YY)" ở danh sách hồ sơ của màn Viện phí.' || CHR(13) || CHR(10) ||
       '- 1: Có hiện, cột nằm giữa Mã điều trị và Tên bệnh nhân.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không hiện.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.ShowTreatmentColumn');

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.ShowFinishedFilter',
       '0',
       '0',
       'Hiện ô tích "Chỉ hiện hồ sơ đã xong 100% DVKT" trên danh sách hồ sơ của màn Viện phí.' || CHR(13) || CHR(10) ||
       '- 1: Có hiện, mở màn thì chưa tích.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không hiện.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.ShowFinishedFilter');

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.AutoRefreshSeconds',
       '0',
       '0',
       'Số giây giữa hai lần màn Viện phí hỏi lại trạng thái y lệnh của hồ sơ đang mở.' || CHR(13) || CHR(10) ||
       '- 0: Tắt tự cập nhật.' || CHR(13) || CHR(10) ||
       '- Lớn hơn 0: Ít nhất 15 giây, nhỏ hơn 15 thì màn tự lấy 15.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ExecuteServiceCount.AutoRefreshSeconds');

COMMIT;
