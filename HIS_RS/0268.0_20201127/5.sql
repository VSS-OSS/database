declare
	v_check number;
begin
	select count(1) into v_check
	from user_tab_cols
	where table_name = 'HIS_TREATMENT'
	and column_name = 'IN_CODE_SEED_CODE';

	if v_check = 0 then
		execute immediate 'ALTER TABLE HIS_TREATMENT ADD (IN_CODE_SEED_CODE VARCHAR2(20) ) ';
        execute immediate 'CREATE INDEX HIS_TREATMENT_INDEX33 ON HIS_TREATMENT (IN_CODE_SEED_CODE)';
        execute immediate 'COMMENT ON COLUMN HIS_TREATMENT.IN_CODE_SEED_CODE IS ''Ma de sinh ra IN_CODE''';
		
		execute immediate 'update his_treatment set in_code_seed_code = substr(in_code, 7, length(in_code) - 5) where in_code is not null and create_time > 20200101000000'; 
		commit;
	end if;
end;