INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.STORE_CODE_OPTION_DETAIL', '',
'Mô tả: Khai báo thông tin chi tiết định dạng sinh số lưu trữ. Giá trị khai báo tại key có dạng'|| CHR(13) || CHR(10) ||
'<#DEPARTMENT_CODE:>: mã khoa' || CHR(13) || CHR(10) ||
'<#STORE_MONTH;>: Tháng lưu trữ' || CHR(13) || CHR(10) ||
'<#STORE_YEAR;>: Năm lưu trữ' || CHR(13) || CHR(10) ||
'<#NUM_ORDER;>: số lưu trữ(bắt buộc có)' || CHR(13) || CHR(10) ||
'<#STORE_CODE;> : mã kho lưu trữ' || CHR(13) || CHR(10) ||
'<#PATIENT_TYPE_CODE;> : mã đối tượng bệnh nhân' || CHR(13) || CHR(10) ||
'<#TREATMENT_TYPE_CODE;>: diện điều trị' || CHR(13) || CHR(10) ||
'<Loại sinh số>: (bắt buộc có)' || CHR(13) || CHR(10) ||
'   - Giá trị 1: Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ (dãy số liên tục)' || CHR(13) || CHR(10) ||
'   - Giá trị 2: Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục)' || CHR(13) || CHR(10) ||
'Ví dụ: muốn sinh số theo dạng <mã khoa>/<STT>/<năm lưu trữ> dải số lưu trữ liên tục thì sẽ khai báo như sau' || CHR(13) || CHR(10) ||
'1|<#DEPARTMENT_CODE;>/<#NUM_ORDER;>/<#STORE_YEAR;>' || CHR(13) || CHR(10) ||
'Trong đó' || CHR(13) || CHR(10) ||
'   - 1 là loại sinh số lưu trữ' || CHR(13) || CHR(10) ||
'   - <#DEPARTMENT_CODE;> : mã khoa' || CHR(13) || CHR(10) ||
'   - <#NUM_ORDER;>: số lưu trữ' || CHR(13) || CHR(10) ||
'   - <#STORE_YEAR;>: năm lưu trữ', '01237',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION_DETAIL');
COMMIT;
