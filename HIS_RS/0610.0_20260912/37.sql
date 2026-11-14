INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.AnticipateList.USE_ANTICIPATE_CREATE_V2_FOR_EDIT',
'',
'Chọn màn hình mở khi bấm Sửa một phiếu dự trù trong chức năng Danh sách dự trù.' || CHR(13) || CHR(10) ||
'1 = Mở màn Tạo dự trù 2 ở chế độ sửa.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = Mở màn Sửa dự trù như hiện tại (mặc định).',
'01409', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AnticipateList.USE_ANTICIPATE_CREATE_V2_FOR_EDIT');
COMMIT;