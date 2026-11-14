INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TREATMENT.XML2076.CT07.NGAY_CHUNG_TU_OPTION', '0', 
'Cấu hình lấy thông tin NGAY_CHUNG_TU của hồ sơ nghỉ hưởng BHXH CT07 khi xuất XML chứng từ.'|| CHR(13) || CHR(10) ||
'- 1: Lấy ngày vào viện (vào khám) của hồ sơ.' || CHR(13) || CHR(10) ||
'- 0: Lấy ngày ra viện .', '01031',  'HIS.Desktop.Plugins.ExportXml2076'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.XML2076.CT07.NGAY_CHUNG_TU_OPTION');

UPDATE HIS_CONFIG set DESCRIPTION = 
'Cấu hình thông tin hiển thị mã bác sĩ của dịch vụ khám thêm trong xml3:'|| CHR(13) || CHR(10) || 
'- 1: Hiển thị đối với dịch vụ khám không phải khám chính BS chỉ định;BS thực hiện.'|| CHR(13) || CHR(10) ||
'- 2: Tất cả dịch vụ kỹ thuật không có kip sẽ hiển thị thông tin BS chỉ định;BS thực hiện.'|| CHR(13) || CHR(10) ||
'- 3: Công khám chính, vật tư, giường sẽ chỉ lấy thông tin mã mã bác sĩ của 1 người, ưu tiên theo người xử lý đối với khám và ưu tiên theo người chỉ định đối với vật tư và giường. Các dịch vụ khác sẽ hiển thị cả mã bác sĩ chỉ định và thực hiện hoặc là kíp thực hiện nếu có.'|| CHR(13) || CHR(10) ||
'- 4: Vật tư, giường sẽ chỉ lấy thông tin mã bác sĩ của người chỉ định. Các dịch vụ kỹ thuật khác sẽ hiển thị cả mã bác sĩ chỉ định và thực hiện hoặc là kíp thực hiện nếu có và không lọc trùng thông tin.'
WHERE KEY = 'XML.EXPORT.4210.XML3.MA_BAC_SI_EXAM_OPTION';
COMMIT;