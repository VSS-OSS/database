--NẾU KHÔNG PHẢI DB BỆNH VIỆN THÌ KHÔNG CẦN CHẠY SCRIPT NÀY

delete from acs_module_role a where exists (select 1 from acs_module b where a.module_id = b.id and b.module_link in (
'HIS.Desktop.Plugins.ScnVaccination',
'HIS.Desktop.Plugins.ScnAllergic',
'HIS.Desktop.Plugins.ScnHealthRisk',
'HIS.Desktop.Plugins.ScnDisability',
'HIS.Desktop.Plugins.ScnDisease'
));

delete from acs_module where module_link in (
'HIS.Desktop.Plugins.ScnVaccination',
'HIS.Desktop.Plugins.ScnAllergic',
'HIS.Desktop.Plugins.ScnHealthRisk',
'HIS.Desktop.Plugins.ScnDisability',
'HIS.Desktop.Plugins.ScnDisease'
);

update acs_module set icon_link = 'vi-tri.png' where module_link = 'HIS.Desktop.Plugins.HisWorkPlace';
update acs_module set icon_link = 'thai.png' where module_link = 'HIS.Desktop.Plugins.HisBornResult';
update acs_module set icon_link = 'thai.png' where module_link = 'HIS.Desktop.Plugins.HisBornPosition';
update acs_module set icon_link = 'bao-che.png' where module_link = 'HIS.Desktop.Plugins.HisDispenseList';

update acs_module set module_name = 'Cấu hình tài khoản (admin)' where module_link = 'HIS.Desktop.Plugins.SdaConfigAppUser';