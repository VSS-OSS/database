INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'XML.EXPORT.MA_GIUONG_OPTION', '', 
'Cấu hình hiển thị thông tin mã giường trong XML'|| CHR(13) || CHR(10) ||
'- 1: hiển thị mã giường ở các dịch vụ có thời gian chỉ định trong thời gian sử dụng giường.' || CHR(13) || CHR(10) ||
'- Khác 1: chỉ hiển thị ở dịch vụ giường.', '01065',  'HIS.Desktop.Plugins.ExportXmlQD4210'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'XML.EXPORT.MA_GIUONG_OPTION');

UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Cấu hình thông tin hiển thị mã bác sĩ trong xml3:'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị đối với dịch vụ khám không phải khám chính BS chỉ định;BS thực hiện.' || CHR(13) || CHR(10) ||
'- 2: Tất cả dịch vụ kỹ thuật không có kip sẽ hiển thị thông tin BS chỉ định;BS thực hiện.' || CHR(13) || CHR(10) ||
'- 3: Công khám chính, vật tư, giường sẽ chỉ lấy thông tin mã mã bác sĩ của 1 người, ưu tiên theo người xử lý đối với khám và ưu tiên theo người chỉ định đối với vật tư và giường. Các dịch vụ khác sẽ hiển thị cả mã bác sĩ chỉ định và thực hiện hoặc là kíp thực hiện nếu có.' || CHR(13) || CHR(10) ||
'- 4: Vật tư, giường sẽ chỉ lấy thông tin mã bác sĩ của người chỉ định. Các dịch vụ kỹ thuật khác sẽ hiển thị cả mã bác sĩ chỉ định và thực hiện hoặc là kíp thực hiện nếu có và không lọc trùng thông tin.' || CHR(13) || CHR(10) ||
'- 5: Công khám chính, vật tư, giường sẽ chỉ lấy thông tin mã mã bác sĩ của 1 người, ưu tiên theo người xử lý đối với khám và ưu tiên theo người chỉ định đối với vật tư và giường. Các dịch vụ khác sẽ hiển thị cả mã bác sĩ chỉ định;kỹ thuật viên;bác sĩ thực hiện hoặc kíp thực hiện nếu có. Dịch vụ xét nghiệm lấy kỹ thuật viên là người tiếp nhận mẫu nếu có.'
  WHERE KEY = 'XML.EXPORT.4210.XML3.MA_BAC_SI_EXAM_OPTION';
