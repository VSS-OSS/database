-- Viec TN-377 (BV Nguyen Tri Phuong): Tiep don kiem tra dien dieu tri theo cau hinh "Dien dieu tri" cua khoa.
-- Them khoa cau hinh MOS.HIS_DEPARTMENT.CHECK_ALLOW_TREATMENT_TYPE_ON_REGISTER (mac dinh 0 = tat).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_DEPARTMENT.CHECK_ALLOW_TREATMENT_TYPE_ON_REGISTER',
       '0',
       '0',
       'Kiểm tra diện điều trị theo cấu hình "Diện điều trị" của khoa vào viện khi tiếp đón.' || CHR(13) || CHR(10) ||
       '- 1: Có. Khoa vào viện là khoa của phòng tiếp đón (hoặc khoa của phòng khám đầu tiên khi bật MOS.IS_AUTO_DETECT_RECEIVING_DEPARTMENT_BY_FIRST_EXAM_EXECUTE_ROOM). Màn Tiếp đón chỉ cho chọn các diện khoa cho phép; máy chủ báo "Khoa ... không cho phép điều trị với diện ..." và không tạo hồ sơ khi diện không thuộc khoa (cả tiếp đón qua kiosk). Thêm, sửa lần đổi đối tượng sang diện khoa không cho phép cũng bị chặn. Khoa chưa cấu hình diện nào thì không chặn.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không kiểm tra (như hiện tại).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.RegisterV2',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_DEPARTMENT.CHECK_ALLOW_TREATMENT_TYPE_ON_REGISTER')
/

COMMIT
/
