update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NB') where module_link = 'HIS.Desktop.Plugins.Patient';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NB') where module_link = 'HIS.Desktop.Plugins.PatientInfo';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'NB') where module_link = 'HIS.Desktop.Plugins.PatientUpdateCard';

update acs_module_group set module_group_name = 'Bệnh nhân' where module_group_code = 'NB';

INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME) VALUES ('TIEM', 'Tiêm chủng');
INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME) VALUES ('VTMA', 'Vitamin A');
INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME) VALUES ('BADT', 'Bệnh án điện tử');

update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'VTMA') where module_link = 'HIS.Desktop.Plugins.VitaminA';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'VTMA') where module_link = 'HIS.Desktop.Plugins.VitaminAList';
update acs_module a set a.module_group_id = (select b.id from acs_module_group b where b.module_group_code = 'BADT') where module_link = 'HIS.Desktop.Plugins.EmrDocumentType';