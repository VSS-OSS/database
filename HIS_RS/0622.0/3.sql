-- TKT-1090 (BV Thai Binh): XML7 MA_BS/TEN_BS theo bac si ky giay ra vien (QD 3556)
-- Khoa cau hinh HIS.QD_130_BYT.XML7.MA_BS_OPTION (mac dinh rong, giu nhu hien tai - lay truong khoa).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.QD_130_BYT.XML7.MA_BS_OPTION',
       '',
       '',
       'Nguồn MA_BS/TEN_BS của XML7 (giấy ra viện) khi xuất XML 130 và XML 3176' || CHR(13) || CHR(10) ||
       '- 1: Lấy bác sĩ ký giấy ra viện theo QĐ 3556: bác sĩ điều trị chọn khi kết thúc điều trị, không có thì người kết thúc điều trị. MA_BS = số giấy phép hành nghề.' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Như hiện tại, lấy trưởng khoa (XML 130: trưởng khoa trong danh mục khoa kết thúc, mã BHXH; XML 3176: phó khoa ký thay, không có thì trưởng khoa, số GPHN)',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.ExportXmlQD130',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML7.MA_BS_OPTION')
/
COMMIT
/
