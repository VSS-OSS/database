INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.ALLOW_TO_EDIT_INCODE', '0', 'Cấu hình cho phép sửa số vào viện hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'1: Cho phép sửa' || CHR(13) || CHR(10) ||
'Khác 1: Không cho phép sửa');

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình thông tin hiển thị mã bác sĩ của dịch vụ khám thêm trong xml3' || CHR(13) || CHR(10) ||
'- 1: Hiển thị đối với dịch vụ khám BS chỉ định;BS thực hiện' || CHR(13) || CHR(10) ||
'- 2: Tất cả dịch vụ kỹ thuật không có kip sẽ hiển thị thông tin BS chỉ định;BS thực hiện'
WHERE 
KEY = 'XML.EXPORT.4210.XML3.MA_BAC_SI_EXAM_OPTION';

COMMIT;