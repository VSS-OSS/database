INSERT INTO EMR_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS, IS_ACTIVE, IS_DELETE)
SELECT 'EMR.INTERGRATE.API_ADDRESS.NOTIFY_PATIENT_SIGN', NULL, NULL,
'Địa chỉ API của bệnh viện (ngăn cách bằng dấu "|") mà EMR gọi khi tới lượt bệnh nhân/người nhà ký một văn bản, để bệnh viện gửi thông báo cho bệnh nhân.' || CHR(13) || CHR(10) ||
'EMR gửi POST JSON { "ApiData": { PatientCode, PatientName, TreatmentCode, DocumentId, DocumentCode, DocumentName, EmrSignId, Content, RefLink, ... } }.' || CHR(13) || CHR(10) ||
'Tới lượt: văn bản ký song song thì ngay khi tạo; ký tuần tự thì khi các lượt ký trước đã ký xong. Mỗi lượt ký chỉ báo một lần.' || CHR(13) || CHR(10) ||
'Để trống: không gửi (mặc định). Đổi giá trị xong cần nạp lại cấu hình trên server (API EmrConfig/ResetAll).',
NULL, 1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.INTERGRATE.API_ADDRESS.NOTIFY_PATIENT_SIGN');

INSERT INTO EMR_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS, IS_ACTIVE, IS_DELETE)
SELECT 'EMR.INTERGRATE.NOTIFY_PATIENT_SIGN.REF_LINK_FORMAT', NULL, NULL,
'Mẫu đường dẫn RefLink gửi kèm thông báo bệnh nhân ký (khóa EMR.INTERGRATE.API_ADDRESS.NOTIFY_PATIENT_SIGN). Bệnh nhân mở link này để vào luồng ký.' || CHR(13) || CHR(10) ||
'Tham số thay thế: {DOCUMENT_ID}, {DOCUMENT_CODE}, {EMR_SIGN_ID}, {PATIENT_CODE}, {TREATMENT_CODE}, {HIS_CODE}.' || CHR(13) || CHR(10) ||
'Ví dụ: https://ky.benhvien.vn/ky?doc={DOCUMENT_ID}' || CHR(38) || 'sign={EMR_SIGN_ID}' || CHR(13) || CHR(10) ||
'Để trống: RefLink rỗng, bệnh viện tự dựng link từ DocumentId và EmrSignId. Đổi giá trị xong cần nạp lại cấu hình trên server (API EmrConfig/ResetAll).',
NULL, 1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.INTERGRATE.NOTIFY_PATIENT_SIGN.REF_LINK_FORMAT');
COMMIT;
