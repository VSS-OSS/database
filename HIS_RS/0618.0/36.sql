-- Viec 59445: BV HAGL - KSK, chon chi so xet nghiem hien thi theo tung dich vu (luu theo may)
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.IsSelectTestIndex',
       '0',
       '0',
       'Thiết lập tự động lấy cận lâm sàng ở màn nhập thông tin KSK: cho chọn chỉ số xét nghiệm hiển thị theo từng dịch vụ (lưu theo máy)' || CHR(13) || CHR(10) ||
       '- 1: Thêm dịch vụ có từ 2 chỉ số thì hỏi chọn chỉ số; kết quả tự lấy chỉ gồm các chỉ số đã chọn' || CHR(13) || CHR(10) ||
       '- Khác 1: Không hỏi, lấy toàn bộ chỉ số như cũ (thiết lập chỉ số đã lưu vẫn giữ)',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.EnterKskInfomantionVer2',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.IsSelectTestIndex');
COMMIT;