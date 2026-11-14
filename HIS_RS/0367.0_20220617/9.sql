DECLARE
    tmp_exp_mest_parent_id his_exp_mest.id%type;
	tmp_treatment_codes VARCHAR2(4000);
    tmp_patient_codes VARCHAR2(4000);
	
    CURSOR c_expmestids is
    select id
	from his_exp_mest
	where exp_mest_type_id = 7
		and to_date(create_time, 'YYYYMMDDhh24miss') >= sysdate-31
        ;
BEGIN
    open c_expmestids;
   loop
      fetch c_expmestids into tmp_exp_mest_parent_id;
      exit when c_expmestids%notfound;
      begin	
			select listagg(tdl_treatment_code,';') within group (order by tdl_treatment_code) into tmp_treatment_codes
			from(
				select distinct tdl_treatment_code
				from his_exp_mest
				where aggr_exp_mest_id = tmp_exp_mest_parent_id
			);
            
            select listagg(tdl_patient_code,';') within group (order by tdl_patient_code) into tmp_patient_codes
			from(
				select distinct tdl_patient_code
				from his_exp_mest
				where aggr_exp_mest_id = tmp_exp_mest_parent_id
			);
            
			update his_exp_mest
            set tdl_aggr_treatment_code = tmp_treatment_codes, tdl_aggr_patient_code = tmp_patient_codes
			where id = tmp_exp_mest_parent_id;
      end;
   end loop;
   close c_expmestids;
END;