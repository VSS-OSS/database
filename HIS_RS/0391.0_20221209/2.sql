UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú.'|| CHR(13) || CHR(10) ||
'- 2: Chỉ bắt buộc với BN điều trị nội trú.'|| CHR(13) || CHR(10) ||
'- 3: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú/điều trị ban ngày.'|| CHR(13) || CHR(10) ||
'- 4: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú ngoại trừ “Khoa cấp cứu”.'|| CHR(13) || CHR(10) ||
'- 5: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú ngoại trừ “Khoa cấp cứu” hoặc điều trị ngoại trú'
where KEY = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_FINISHING_WITH_STAY_IN_PATIENT';

UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Bắt buộc bệnh nhân điều trị nội trú/điều trị ngoại trú phải lĩnh hết thuốc trước khi ra khỏi khoa.'|| CHR(13) || CHR(10) ||
'- 2: Chỉ bắt buộc với BN điều trị nội trú.'|| CHR(13) || CHR(10) ||
'- 3: Bắt buộc bệnh nhân điều trị nội trú/điều trị ngoại trú phải lĩnh hết thuốc trước khi ra khỏi khoa ngoại trừ “Khoa cấp cứu”.'|| CHR(13) || CHR(10) ||
'- 4: Bắt buộc bệnh nhân điều trị nội trú phải lĩnh hết thuốc trước khi ra khỏi khoa ngoại trừ “Khoa cấp cứu” hoặc điều trị ngoại trú.'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Không bắt buộc'
where KEY = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_OUT_OF_DEPARTMENT_WITH_STAY_IN_PATIENT';