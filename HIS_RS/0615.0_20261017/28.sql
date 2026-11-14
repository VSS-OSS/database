INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.BedRoomPartial.ClsTabOption',
       '',
       '',
       'Tách tab CLS theo loại dịch vụ: Xét nghiệm, Siêu âm, X-quang, CT / MRI, TDCN, Nội soi, Giải phẫu bệnh, CLS khác (X-quang, CT / MRI theo Loại chẩn đoán hình ảnh của dịch vụ; dịch vụ CĐHA chưa gán loại nằm ở CLS khác).' || CHR(13) || CHR(10) ||
       '- 1: Màn Buồng bệnh bỏ tab CLS, thay bằng các tab trên; luôn hiện Xét nghiệm, Siêu âm, X-quang, TDCN, Nội soi, các tab còn lại chỉ hiện khi bệnh nhân có y lệnh. Giữ tab đang chọn khi chuyển bệnh nhân. Màn Kết quả CLS (nút Kết quả CLS) thay cây theo ngày bằng các tab có kết quả (kể cả Thủ thuật).' || CHR(13) || CHR(10) ||
       '- 2: Như 1 nhưng màn Buồng bệnh chỉ hiện các tab bệnh nhân có y lệnh.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 hoặc để trống: Như cũ (1 tab CLS, màn Kết quả CLS dạng cây).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.BedRoomPartial,HIS.Desktop.Plugins.ContentSubclinical',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BedRoomPartial.ClsTabOption');
COMMIT;
