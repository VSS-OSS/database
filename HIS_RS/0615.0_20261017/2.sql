INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.CONG_MUA_SAM.BASE_URL',
       '',
       '',
       'Tích hợp Cổng mua sắm (việc 58605). Địa chỉ Cổng mua sắm để HIS gọi kiểm tra và hủy chứng từ, ví dụ: https://congmuasam.vnptnghean.com.vn'
        || CHR(13) || CHR(10) || 'Rỗng: không gọi được (khi MOS.CONG_MUA_SAM.IS_ENABLED = 1 thì thao tác xóa, hủy bị chặn, thao tác sửa được cho phép kèm cảnh báo).',
       '01461',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CONG_MUA_SAM.BASE_URL');