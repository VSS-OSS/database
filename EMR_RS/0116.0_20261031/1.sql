INSERT INTO EMR_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS, IS_ACTIVE, IS_DELETE)
SELECT 'EMR.EMR_SIGN.PATIENT_SIGN_DESCRIPTION_INFO.OPTION', NULL, NULL,
'Cấu hình ký và ghi chú cho luồng bệnh nhân (người nhà bệnh nhân) ký tại Chi tiết bệnh án.' || CHR(13) || CHR(10) ||
'1: khi bấm Bệnh nhân ký / Người nhà ký, phần mềm mở hộp thoại nhập ghi chú kèm chữ ký (không bắt buộc, tối đa 500 ký tự); ghi chú lưu cùng chữ ký, hiển thị dưới dòng "... đã ký" tại vị trí chữ ký bệnh nhân và trong danh sách Ý kiến người ký.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống: luồng bệnh nhân ký như cũ, không nhận ghi chú (mặc định).' || CHR(13) || CHR(10) ||
'Độc lập với cấu hình EMR.EMR_SIGN.SIGN_DESCRIPTION_INFO.OPTION của bác sĩ, điều dưỡng. Đổi giá trị xong cần nạp lại cấu hình ở máy trạm và trên server (API EmrConfig/ResetAll).',
'HIS.Desktop.Plugins.EmrDocument', 1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_SIGN.PATIENT_SIGN_DESCRIPTION_INFO.OPTION');
COMMIT;
