INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.SPLIT_BLOOD_SERVICE_BY_BAG', '',
'Chỉ định chế phẩm máu theo túi ở màn Chỉ định dịch vụ (chế phẩm máu = dịch vụ loại Xét nghiệm có nhóm BHYT Máu).' || CHR(13) || CHR(10) ||
'- 1: dòng chế phẩm máu có nút "XN túi máu" để chọn xét nghiệm riêng cho từng túi; khi lưu, mỗi túi tạo 1 y lệnh gồm 1 chế phẩm số lượng 1 và các xét nghiệm của túi đó' || CHR(13) || CHR(10) ||
'- 0 hoặc không khai báo: tắt (mặc định), chỉ định như hiện tại', '01451', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.SPLIT_BLOOD_SERVICE_BY_BAG');