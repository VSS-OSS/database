INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterV2.IsDefaultTreatmentTypeExam', '0', 
'- 1. Mặc định diện điều trị là khám'|| CHR(13) || CHR(10) ||
' - 0. Mặc định theo diện điều trị cũ nếu hồ sơ cũ có diện điều trị ngoại trú', '01021',  'HIS.Desktop.Plugins.RegisterV2'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.IsDefaultTreatmentTypeExam');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.VIEW_PACS_SECRET_KEY',
'Cấu hình mã bí mật để mã hóa accessnumber sử dụng phục vụ truy cập xem kết quả PACS', '01022',  'HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.VIEW_PACS_SECRET_KEY');

update his_config set
description =  
'- 1: Chặn không cho phép tiếp đón sử dụng thẻ BHYT đã hết hạn hoặc không hợp lệ'|| CHR(13) || CHR(10) || 
'- 2: Chặn không cho phép tiếp đón và Lưu thông tin tại Dòng thời gian nếu sử dụng thẻ BHYT đã hết hạn hoặc không hợp lệ'|| CHR(13) || CHR(10) || 
'- Khác: Không chặn'
where key = 'HIS.Desktop.Plugins.IsBlockingInvalidBhyt';

update his_config set
description =  
'Cấu hình cho phép mở nhiều hồ sơ điều trị của cùng 1 bệnh nhân hay không.'|| CHR(13) || CHR(10) || 
'- 0: Không cho phép.'|| CHR(13) || CHR(10) || 
'- 1: Cho phép.'|| CHR(13) || CHR(10) || 
'- 2: Chỉ cho phép nếu hồ sơ đang mở thuộc chi nhánh khác.'|| CHR(13) || CHR(10) || 
'- 3: Không giới hạn với hồ sơ không phải BHYT. Với hồ sơ BHYT, thì bệnh nhân BHYT chỉ được tạo 1 hồ sơ điều trị "không phải cấp cứu", các hồ sơ còn lại bắt buộc phải check "Là cấp cứu"'|| CHR(13) || CHR(10) || 
'- 4: Bệnh nhân BHYT còn đợt điều trị ngoại trú/nội trú chưa kết thúc điều trị thì không được phép chuyển viện, nhập viện.'|| CHR(13) || CHR(10) || 
'- Khác: Không chặn'
where key = 'MOS.TREATMENT.ALLOW_MANY_TREATMENT_OPENING_OPTION';