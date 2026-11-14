 -- sua dieu kien loc mrs386
 update sar_rety_fofi set is_active=0 where report_type_id=(select id from sar_report_type where report_type_code='MRS00386')  
 and json_output like '%IS_COUNT_EXAM%';
 commit;