INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE) VALUES ('HIS.Desktop.Plugins.Register.NotDisplayedRouteTypeOver','','',
'- 1: Không hiển thị loại Thông tuyến khi tiếp đón BHYT '  || CHR(13) || CHR(10) ||
'- khác 1: Hiển thị',
'HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.CallPatientTypeAlter',1009);

update his_config set description = 
'- 1: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú.'|| CHR(13) || CHR(10) || 
'- 2: Chỉ bắt buộc với BN điều trị nội trú.'|| CHR(13) || CHR(10) ||
'- 3: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú/điều trị ban ngày.'|| CHR(13) || CHR(10) ||
'- 4: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú ngoại trừ trường hợp “Cấp cứu”.'
where key = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_FINISHING_WITH_STAY_IN_PATIENT';

update his_config set description = 
'- 1: Bắt buộc bệnh nhân điều trị nội trú/điều trị ngoại trú phải lĩnh hết thuốc trước khi ra khỏi khoa.'|| CHR(13) || CHR(10) || 
'- 2: Chỉ bắt buộc với BN điều trị nội trú.'|| CHR(13) || CHR(10) ||
'- 3: Bắt buộc bệnh nhân điều trị nội trú/điều trị ngoại trú phải lĩnh hết thuốc trước khi ra khỏi khoa ngoại trừ trường hợp “Cấp cứu”.'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Không bắt buộc'
where key = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_OUT_OF_DEPARTMENT_WITH_STAY_IN_PATIENT';