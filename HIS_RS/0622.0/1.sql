-- TKT-949 (BV Xuyen A Cu Chi): XML thong tuyen xuat luc ket thuc dieu tri chi lay dich vu doi tuong thanh toan BHYT
-- Khoa cau hinh MOS.HIS_TREATMENT.XML_COLLINEAR.ONLY_BHYT_PATIENT_TYPE (mac dinh 0, giu nhu hien tai).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_TREATMENT.XML_COLLINEAR.ONLY_BHYT_PATIENT_TYPE',
       '0',
       '0',
       'XML thông tuyến xuất lúc kết thúc điều trị (tích "Xuất XML thông tuyến")' || CHR(13) || CHR(10) ||
       '- 1: Chỉ gồm các dịch vụ có đối tượng thanh toán BHYT (khớp XML gửi cổng khi màn Xuất XML chọn Đối tượng TT = BHYT). Hồ sơ không có dịch vụ BHYT nào thì không sinh tệp. Bước kiểm XML trước khi lưu ở Kết thúc điều trị cũng chỉ kiểm các dịch vụ này.' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Như hiện tại, gồm mọi dịch vụ của hồ sơ',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.TreatmentFinish',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.XML_COLLINEAR.ONLY_BHYT_PATIENT_TYPE')
/
COMMIT
/
