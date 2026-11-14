
-- sua loi khoi tao sai
update v_sar_rety_fofi set json_output=replace(json_output,'""','null') where  json_output like '%"KEY_GROUP%' and json_output like '%""%';
commit;

 -- them dieu kien loc MRS00020
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00020' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000011'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00020') ), 'Key group hồ sơ', '"KEY_GROUP_TREA":null', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00020') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000011') AND JSON_OUTPUT like '%"KEY_GROUP_TREA":null%'));
commit;

 -- them dieu kien loc MRS00021
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00021' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000011'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00021') ), 'Key group hồ sơ', '"KEY_GROUP_TREA":null', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00021') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000011') AND JSON_OUTPUT like '%"KEY_GROUP_TREA":null%'));
commit;