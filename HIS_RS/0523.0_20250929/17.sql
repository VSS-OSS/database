INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML2.DISPLAY_NGAY_TH_YL_OPTION', '',
'Mô tả: Bắt buộc hiển thị đối với' || CHR(13) || CHR(10) ||
'1: Chỉ hiển thị đối với diện điều trị nội trú (Trường này chỉ bắt buộc trong trường hợp thuốc được sử dụng tại cơ sở KBCB.)' || CHR(13) || CHR(10) ||
'Khác 1: Tất cả các diện điều trị', '01196', ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM HIS_CONFIG 
    WHERE KEY = 'HIS.QD_130_BYT.XML2.DISPLAY_NGAY_TH_YL_OPTION'
);
COMMIT;
