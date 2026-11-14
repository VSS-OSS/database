INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.CONG_MUA_SAM.COMPLIMENTARY_IMP_SOURCE_CODES',
       '',
       '',
       'Tích hợp Cổng mua sắm (việc 58605). Mã các nguồn nhập (danh mục Nguồn nhập) là hàng tặng kèm, cách nhau dấu phẩy. Dòng hàng trên phiếu nhập có lô thuộc các nguồn này được gửi isComplimentary = true.'
        || CHR(13) || CHR(10) || 'Rỗng: không dòng nào là hàng tặng kèm.',
       '01463',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CONG_MUA_SAM.COMPLIMENTARY_IMP_SOURCE_CODES');