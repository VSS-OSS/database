declare
v_max_id number;
v_table_name varchar2(100) := 'his_treatment_end_type_ext';
v_temp number;
begin
	execute immediate 'select max(id) from ' || v_table_name into v_max_id;
	execute immediate 'drop sequence ' || v_table_name || '_seq';
	execute immediate 'create sequence ' || v_table_name || '_seq';
	execute immediate 'alter sequence ' || v_table_name || '_seq increment by ' || v_max_id;
	execute immediate 'select ' || v_table_name || '_seq.nextval from dual' into v_temp; --phai co into ra bien thi cau lenh moi duoc thuc hien
	execute immediate 'alter sequence ' || v_table_name || '_seq increment by 1';
end;