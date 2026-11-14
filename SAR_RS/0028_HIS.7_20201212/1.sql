--sua dieu kien loc mrs658
update sar_rety_fofi set json_output='"IS_NT_NGT_0":{0}'
where report_type_id=(select id from sar_report_type where report_type_code='MRS00658') and json_output like '%IS_NT_NGT%';
--sua dieu kien loc mrs040
update sar_rety_fofi set json_output='"IS_NT_NGT_0":{0}'
where report_type_id=(select id from sar_report_type where report_type_code='MRS00040') and json_output like '%IS_NT_NGT%';
--sua dieu kien loc mrs039
update sar_rety_fofi set json_output='"IS_NT_NGT_0":{0}'
where report_type_id=(select id from sar_report_type where report_type_code='MRS00039') and json_output like '%IS_NT_NGT%';
update sar_rety_fofi set is_require =''
where report_type_id=(select id from sar_report_type where report_type_code='MRS00039') and json_output like '%TREATMENT_TYPE_ID%';
commit;