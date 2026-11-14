-- B1: chay script sau tren db sar_rs cua vien cu
select 'update sar_report_type set report_type_code=report_type_code||''O'';commit;' script from dual
union all
select 'update sar_report_template set report_template_code=report_template_code||''O'';commit;' script from dual
union all
select  'insert into sar_report_type (report_type_code,report_type_name,dll_code,report_type_group_id,DESCRIPTION,IS_ACTIVE,IS_DELETE) values ('''||report_type_code||''','''||report_type_name||''','''||dll_code||''',(select id from sar_report_type_group where report_type_group_code='''||(select report_type_group_code from sar_report_type_group where id=report_type_group_id)||'''),'''','''||is_active||''','''||is_delete||''');commit;' script from sar_report_type
union all
select  'insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE,IS_DELETE) values ((select id from sar_report_type where report_type_code='''||report_type_code||'''),(select id from sar_form_field where form_field_code ='''||form_field_code||'''),'''||num_order||''','''||DESCRIPTION||''','''||json_output||''','''||is_require||''','''||is_active||''','''||is_delete||''');commit;' script from v_sar_rety_fofi
union all
select  'insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL,IS_ACTIVE,IS_DELETE) values ((select id from sar_report_type where report_type_code='''||report_type_code||'''),'''||report_template_code||''','''||report_template_name||''','''||REPORT_TEMPLATE_URL||''','''||is_active||''','''||is_delete||''');commit;' script from v_sar_report_template
;
-- B2: export ra xlsx, copy file ket qua sang vien moi va thoat khoi vien cu.
-- B3: copy script trong file excel vua export sang db sar_rs cua vien moi roi chay toan bo script vua export (truong hop do excel sinh dau "" thi replace "insert -> insert va commit;" -> commit; truoc khi chay)
-- B4: tao thu bao cao, neu thanh cong thi chay B5 de xoa bieu mau, dieu kien loc cu, neu khong thanh cong thi chay script rollback o B6
-- B5: xoa bieu mau, dieu kien loc cu:
--delete from sar_report where create_time<to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_report_template where create_time<to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_rety_fofi  where  create_time<to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_user_report_type where  create_time<to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_report_type where create_time<to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--commit;
-- B6: rollback du lieu neu thuc hien chuyen that bai
--delete from sar_report where create_time>to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_report_template where create_time>to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_rety_fofi  where  create_time>to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_user_report_type where  create_time>to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--delete from sar_report_type where create_time>to_char(trunc(sysdate,'DD'),'YYYYMMDDHH24MISS');
--commit;
--update sar_report_type set report_type_code=substr(report_type_code,1,length(report_type_code)-1) where substr(report_type_code,length(report_type_code),1)='O';
--commit;
--update sar_report_template set report_template_code=substr(report_template_code,1,length(report_template_code)-1) where substr(report_template_code,length(report_template_code),1)='O';
--commit;


