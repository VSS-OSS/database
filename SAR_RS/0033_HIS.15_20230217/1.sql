update sar_rety_fofi set is_active=0 where json_output like '%"MEDI_STOCK_CODE__CHMSs"%' and report_type_id in (select id from sar_report_type where report_type_code='MRS00105');
commit;

-- them dieu kien loc MRS00653
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00653' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00653') ), 'Thu ngân:', '"CASHIER_LOGINNAMEs":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00653') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016') AND JSON_OUTPUT like '%"CASHIER_LOGINNAMEs"%'));
commit;
-- sua dieu kien loc mrs201
update sar_rety_fofi set description='Không lấy thuốc vật tư' where json_output like '%"IS_NOT_TAKE_MEMA"%' and report_type_id in (select id from sar_report_type where report_type_code='MRS00201');
commit;
update sar_rety_fofi set description='Trạng thái y lệnh' where json_output like '%"SERVICE_REQ_STT_IDs"%' and report_type_id in (select id from sar_report_type where report_type_code='MRS00201');
commit;
update sar_rety_fofi set description='Đối tượng thanh toán' where json_output like '%"PATIENT_TYPE_IDs"%' and report_type_id in (select id from sar_report_type where report_type_code='MRS00201');
commit;

-- them dieu kien loc MRS00201
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00201' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00201') ), 'Cho phép dịch vụ có kết quả nhưng chưa hoàn thành', '"ALLOW_HAS_CONCLUDE":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00201') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%"ALLOW_HAS_CONCLUDE"%'));
commit;

-- them dieu kien loc MRS00201
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00201' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00201') ), 'Không tách chi tiết chỉ số', '"IS_NOT_INDEX":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00201') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%"IS_NOT_INDEX"%'));
commit;