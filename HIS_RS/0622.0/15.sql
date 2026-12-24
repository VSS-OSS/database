-- TKT-903 (BVDK Tinh Thai Binh): Benh nhan TRAI TUYEN khong duoc ap dung mien cung chi tra (5 nam + 6 thang)
-- Khoa cau hinh MOS.BHYT.OFF_ROUTE_NOT_APPLY_COPAYMENT_EXEMPTION (mac dinh 0, giu nhu hien tai).
-- Vien can ap dung: sau khi chay script, cap nhat VALUE = '1' (cau UPDATE cuoi file, dang de comment).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.BHYT.OFF_ROUTE_NOT_APPLY_COPAYMENT_EXEMPTION',
       '0',
       '0',
       'Miễn cùng chi trả (đủ 5 năm liên tục + cùng chi trả vượt 6 tháng lương cơ sở) đối với bệnh nhân BHYT trái tuyến' || CHR(13) || CHR(10) ||
       '- 1: Bệnh nhân TRÁI TUYẾN ở mọi diện điều trị (khám, ngoại trú, nội trú...) KHÔNG được áp dụng miễn cùng chi trả dù đã nhập đủ thông tin; tính như bệnh nhân không có thông tin miễn cùng chi trả (hưởng theo mức hưởng đầu thẻ / tỉ lệ trái tuyến). Căn cứ điểm c khoản 1 Điều 22 Luật BHYT. Bệnh nhân đúng tuyến đủ điều kiện vẫn được miễn cùng chi trả.' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Như hiện tại',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       NULL,
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.BHYT.OFF_ROUTE_NOT_APPLY_COPAYMENT_EXEMPTION')
/
COMMIT
/

-- Bat cho vien (vd BVDK Tinh Thai Binh):
-- UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'MOS.BHYT.OFF_ROUTE_NOT_APPLY_COPAYMENT_EXEMPTION'
-- /
-- COMMIT
-- /