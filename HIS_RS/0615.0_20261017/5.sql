INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.CONG_MUA_SAM.USAGE_EXP_MEST_TYPE_IDS',
       '',
       '',
       'Tích hợp Cổng mua sắm (việc 58605). ID các loại phiếu xuất (HIS_EXP_MEST_TYPE) tính là cấp phát cho khoa phòng sử dụng trong báo cáo nhập - xuất - tồn gửi Cổng mua sắm (outgoingUsageQuantity), cách nhau dấu phẩy. Khoa Dược chốt danh sách.'
        || CHR(13) || CHR(10) || 'Rỗng: outgoingUsageQuantity luôn bằng 0.',
       '01464',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CONG_MUA_SAM.USAGE_EXP_MEST_TYPE_IDS');