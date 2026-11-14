--xoa cac bao cao chua tung su dung
update sar_report_type set is_active=0 where report_type_code 
    in ('MRS00012','MRS00016','MRS00015','MRS00014','MRS00320','MRS00442','MRS00462','MRS00466');
    delete from sar_report_template where report_type_id in (
    select id from sar_report_type where report_type_code in ('MRS00012','MRS00016','MRS00015','MRS00014','MRS00320','MRS00442','MRS00462','MRS00466'));
    commit;