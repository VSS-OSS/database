update SAR_RETY_FOFI set FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'),JSON_OUTPUT = '"MEDI_STOCK_IDs":{0}' where ID = (select id from SAR_RETY_FOFI
where FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009' and REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00496') and JSON_OUTPUT = '"MEDI_STOCK_ID":{0}'));
commit;

update SAR_RETY_FOFI set FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'),JSON_OUTPUT = '"EXECUTE_ROOM_IDs":{0}' where ID = (select id from SAR_RETY_FOFI
where FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009' and REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00051') and JSON_OUTPUT = '"EXECUTE_ROOM_ID":{0}'));
commit;


 --them mau chi tiet MRS00330a
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00330'),'MRS0033002','Báo cáo thu tiền viện phí','{"FILE_NAME":"MRS00330_BaoCaoTongHopBienLaiThuTien.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00330_BaoCaoTongHopBienLaiThuTien.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0033002');
commit;


-- them dieu kien loc MRS00330
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00330' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00330') ), 'Gộp theo mã điều trị', ''||chr(34)||'IS_MERGE_TREATMENT'||chr(34)||':{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00330') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_MERGE_TREATMENT'||chr(34)||':{0}%'));
commit;

INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00330' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00330') ), 'Loại thanh toán:', chr(34)||'INPUT_DATA_ID_PATIENT_TYPE'||chr(34)||':{0},'||chr(34)||'PATIENT_TYPE_DATA'||chr(34)||':'||chr(34)||'Theo đối tượng BN,BHYT,Nhân dân'||chr(34)||'_OUTPUT0:001', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00330') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009') AND JSON_OUTPUT like '%INPUT_DATA_ID_PATIENT_TYPE:{0},'||chr(34)||'PATIENT_TYPE_DATA'||chr(34)||':'||chr(34)||'Theo đối tượng BN,BHYT,Nhân dân'||chr(34)||'_OUTPUT0:001%'));
commit;

-- them dieu kien loc MRS00249
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,is_active) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00249' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00249') ), 'Lấy bệnh nhân tạm ứng chưa thanh toán nhưng đã kết thúc ra viện', ''||chr(34)||'IS_PATIENT_DEPOSIT_NOT_BILL_OUT_TIME'||chr(34)||':{0}', null,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00249') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_PATIENT_DEPOSIT_NOT_BILL_OUT_TIME'||chr(34)||':{0}%'));
commit;

--them bieu bao cao
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('TKB0000034','Danh sách bệnh nhân điều trị chưa tạm ứng (đối với bệnh nhân chưa ra viện)','');

--them mau chi tiet TKB0000034
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000034'),'TKB000003401','Danh sách bệnh nhân điều trị chưa tạm ứng (đối với bệnh nhân chưa ra viện)','{"FILE_NAME":"TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB000003401');
commit;

-- them dieu kien loc TKB0000034
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000034' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000034') ), 'Thời gian', '"TIME_FROM":{0},"TIME_TO":{1}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000034') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%"TIME_FROM":{0},"TIME_TO":{1}%'));
commit;

--them bieu bao cao
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('TKB0000033','Tổng số bệnh nhân đang điều trị','');

--them mau chi tiet TKB0000033
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000033'),'TKB000003301','Tổng số bệnh nhân đang điều trị','{"FILE_NAME":"TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB000003301');
commit;

-- them dieu kien loc TKB0000033
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000033' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000033') ), 'Thời gian', '"TIME_FROM":{0},"TIME_TO":{1}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000033') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%"TIME_FROM":{0},"TIME_TO":{1}%'));
commit;


