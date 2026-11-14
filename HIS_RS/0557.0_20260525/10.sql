INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML1.NGAY_VAO_NOI_TRU_OPTION','0',
    'Tùy chọn xử lý trường NGAY_VAO_NOI_TRU trong XML1.' || CHR(13) || CHR(10) ||
    'Khác 1: Luôn ghi giá trị CLINICAL_IN_TIME (định dạng yyyyMMddHHmm).' || CHR(13) || CHR(10) ||
    '1: Để trống khi diện điều trị BHYT là ngoại trú (MA_LOAI_KCB thuộc 02,05,08); các trường hợp khác ghi CLINICAL_IN_TIME (định dạng yyyyMMddHHmm).', '01291',''
FROM DUAL
WHERE NOT EXISTS(SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML1.NGAY_VAO_NOI_TRU_OPTION');
COMMIT;