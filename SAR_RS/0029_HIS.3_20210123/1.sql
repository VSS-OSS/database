update sar_rety_fofi set json_output = '"IS_FEE_OF_BHYT":{0}_OUTPUT0:false' where report_type_id =(select id from sar_report_type where report_type_code='MRS00556')
and json_output like '%"IS_FEE_OF_BHYT":{0}_OUTPUT0:true%';
commit;