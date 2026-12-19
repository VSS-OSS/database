-- Ke tieu hao tu dong (xu ly dich vu CLS, api HisServiceReq/ExpPresCreateByConfig): doi tuong thanh toan cua thuoc/vat tu
-- tieu hao khi dich vu la BHYT ma thuoc/vat tu thieu thong tin BHYT (phan hoi BV DH Y Duoc Hoang Anh Gia Lai).
-- Them khoa cau hinh MOS.HIS_SERE_SERV.AUTO_EXPEND_PRES_PATIENT_TYPE_OPTION (mac dinh 0 = nhu hien tai).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SERE_SERV.AUTO_EXPEND_PRES_PATIENT_TYPE_OPTION',
       '0',
       '0',
       'Đối tượng thanh toán của thuốc/vật tư khi tự động kê tiêu hao lúc xử lý dịch vụ, trong trường hợp dịch vụ là BHYT mà thuốc/vật tư thiếu thông tin BHYT (không có nhóm BHYT, sai nhóm, thuốc thiếu mã hoạt chất BHYT).' || CHR(13) || CHR(10) ||
       '- 1: Thuốc/vật tư đó lấy đối tượng viện phí (MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.HOSPITAL_FEE), các thuốc/vật tư đủ thông tin BHYT vẫn là BHYT.' || CHR(13) || CHR(10) ||
       '- 2: Thuốc/vật tư đó lấy đối tượng dịch vụ (MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.SERVICE), các thuốc/vật tư đủ thông tin BHYT vẫn là BHYT.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2: Mọi thuốc/vật tư lấy đối tượng của dịch vụ (như hiện tại; thuốc/vật tư thiếu thông tin BHYT làm phiếu tiêu hao không tạo được).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.ServiceExecute',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.AUTO_EXPEND_PRES_PATIENT_TYPE_OPTION')
/

COMMIT
/
