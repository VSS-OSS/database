INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, CONFIG_CODE, DESCRIPTION, MODULE_LINKS) 
select 'MOS.HIS_KSK_CONSTRACT.RESTRICTED_ACCESSING', '0', '1008',
'Cấu hình áp dụng nghiệp vụ giới hạn quyền truy cập hồ sơ khám sức khỏe hay không'|| CHR(13) || CHR(10)|| CHR(13) || CHR(10)||
'- 1: Có áp dụng. Chỉ cho phép xem các hồ sơ khám sức khỏe nếu hợp đồng khám sức khỏe không thiết lập "Giới hạn truy cập" hoặc có thiết lập "Giới hạn truy cập" và người dùng được gán quyền truy cập' || CHR(13) || CHR(10)||
'- Khác 1: Không áp dụng' || CHR(13) || CHR(10)
, 'HIS.Desktop.Plugins.ServiceReqList,HIS.Desktop.Plugins.TreatmentHistory,HIS.Desktop.Plugins.TreatmentList,HIS.Desktop.Plugins.KskContract,HIS.Desktop.Plugins.MedicalStoreV2' 
from dual 
where not exists (select 1 from his_config where key = 'MOS.HIS_KSK_CONSTRACT.RESTRICTED_ACCESSING');


UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'MOS.HIS_KSK_CONSTRACT.RESTRICTED_ACCESSING' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01043');

COMMIT;