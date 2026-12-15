-- Dong bo tu SVN Database EMR_RS/0117.0_20261114/2.sql (r13170, nampp, Nov 19)
-- Viec 59472 (khainq, FE d6ac3499f + 11ecc03cd 07/10/2026): HIS.Desktop.Plugins.EmrDocument doc key nay de danh dau van ban ky trung.
-- DB test IMSYSDB da co dong EMR_CONFIG (tao tay 07/10) nhung chua co script EMR_RS.
INSERT INTO EMR_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS, IS_ACTIVE, IS_DELETE)
SELECT 'EMR.EMR_DOCUMENT.IS_WARNING_DUPLICATE_SIGNED_DOCUMENT', NULL, NULL,
'Thiết lập đánh dấu văn bản ký trùng tại màn hình Chi tiết bệnh án. Văn bản được coi là trùng khi cùng hồ sơ, cùng loại văn bản, cùng mã HIS và có chung ít nhất một người đã ký. Bản cũ hiển thị dấu "!", bản ký mới nhất hiển thị phía trên các bản cũ.' || CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng',
NULL, 1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_DOCUMENT.IS_WARNING_DUPLICATE_SIGNED_DOCUMENT');
COMMIT;
