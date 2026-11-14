--sửa tên 1 số module theo khuyến nghị
update acs_module set module_name = 'Tạo bệnh nhân' where module_link = 'HIS.Desktop.Plugins.PatientInfo';
update acs_module set module_name = 'Duyệt hồ sơ BHYT' where module_link = 'HIS.Desktop.Plugins.InsuranceExpertise';
update acs_module set module_name = 'Phác đồ điều trị' where module_link = 'HIS.Desktop.Plugins.ServiceIcd';

insert into acs_module_group (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('TI','Tiện ích'); -->sửa lại id = 20 nếu là db release
insert into acs_module_group (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('NDM','Nội dung mẫu'); -->sửa lại id = 21 nếu là db release

--update 2 module này vào tiện ích
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'TI') where module_link = 'HIS.Desktop.Plugins.XMLViewer';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'TI') where module_link = 'HIS.Desktop.Plugins.ReportCountTreatment';

--update module mẫu... vào nhóm nội dung mẫu
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.HisCareTemp';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.HisTrackingTemp';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.HisExamServiceTemp';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.SereServTemplate';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.TextLibrary';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.HisExpMestTemplate';
