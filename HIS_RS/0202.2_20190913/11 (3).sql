insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('IS_FOR_SERE_SERV','Trả kết quả');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('IS_FOR_SERE_SERV_PTTT','Phiếu gây mê trước phẫu thuật');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('IS_HAS_DEATH_TIME','Hồ sơ điều trị có thời gian tử vong');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('IS_FOR_TREATMENT','Hiển thị cho hồ sơ điều trị');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('IS_FOR_SERVICE_REQ','Hiển thị cho yêu cầu dịch vụ');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('IS_HAS_CLINICAL_IN_TIME','Hồ sơ điều trị có thời gian nhập viện');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('SERVICE_REQ_TYPE_IDS','Loại yêu cầu dịch vụ');
insert into his_form_type_cfg(FORM_TYPE_CFG_CODE,DESCRIPTION) values ('SERVICE_TYPE_IDS','Loại dịch vụ');
-----
insert into his_form_type_cfg_data(FORM_TYPE_CFG_ID,FORM_TYPE_CODE,VALUE) values ((select id from his_form_type_cfg where FORM_TYPE_CFG_CODE = 'IS_FOR_SERE_SERV'),'Frd000007',NULL);
insert into his_form_type_cfg_data(FORM_TYPE_CFG_ID,FORM_TYPE_CODE,VALUE) values ((select id from his_form_type_cfg where FORM_TYPE_CFG_CODE = 'SERVICE_TYPE_IDS'),'Frd000007',NULL);
insert into his_form_type_cfg_data(FORM_TYPE_CFG_ID,FORM_TYPE_CODE,VALUE) values ((select id from his_form_type_cfg where FORM_TYPE_CFG_CODE = 'IS_FOR_SERE_SERV_PTTT'),'Frd000009',NULL);
insert into his_form_type_cfg_data(FORM_TYPE_CFG_ID,FORM_TYPE_CODE,VALUE) values ((select id from his_form_type_cfg where FORM_TYPE_CFG_CODE = 'IS_FOR_TREATMENT'),'Frd000008',NULL);
insert into his_form_type_cfg_data(FORM_TYPE_CFG_ID,FORM_TYPE_CODE,VALUE) values ((select id from his_form_type_cfg where FORM_TYPE_CFG_CODE = 'IS_FOR_TREATMENT'),'Frd000004',NULL);
