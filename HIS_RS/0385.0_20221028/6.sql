update his_config set 
description =  
'- 1: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú'|| CHR(13) || CHR(10) || 
'- 2: Chỉ bắt buộc với BN điều trị nội trú'|| CHR(13) || CHR(10) ||
'- 3: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú/điều trị ban ngày'
where key = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_FINISHING_WITH_STAY_IN_PATIENT';