update his_config set description = 'Cấu hình cho phép mở nhiều hồ sơ điều trị của cùng 1 bệnh nhân hay không.'|| CHR(13) || CHR(10) || 
'0: Không cho phép'|| CHR(13) || CHR(10) || 
'1: Cho phép.'|| CHR(13) || CHR(10) ||
'2: Chỉ cho phép nếu hồ sơ đang mở thuộc chi nhánh khác.'|| CHR(13) || CHR(10) ||
'3: Không giới hạn với hồ sơ không phải BHYT. Với hồ sơ BHYT, thì bệnh nhân BHYT chỉ được tạo 1 hồ sơ điều trị "không phải cấp cứu", các hồ sơ còn lại bắt buộc phải check "Là cấp cứu"' 
where key = 'MOS.TREATMENT.ALLOW_MANY_TREATMENT_OPENING_OPTION';

COMMIT;