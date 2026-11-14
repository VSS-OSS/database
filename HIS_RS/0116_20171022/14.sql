--select id, medi_stock_name from his_medi_stock;
--chay neu co loi thi bao tiencb
DECLARE
    tmp_id his_sere_serv.id%type;
    tmp_json his_sere_serv.json_patient_type_alter%type;
    tmp_check number;
    
    tmp_begin number;
    tmp_end number;
    tmp_text his_sere_serv.json_patient_type_alter%type;
    
    CURSOR c_sere_servs is
      SELECT s.id, s.json_patient_type_alter
      FROM his_sere_serv s
      join his_treatment t on t.id = s.tdl_treatment_id
      where json_patient_type_alter is not null and hein_card_number is not null and t.is_lock_hein is null;
BEGIN
     open c_sere_servs;
     loop
        fetch c_sere_servs into tmp_id, tmp_json;
        exit when c_sere_servs%notfound;
        begin
            SELECT INSTR(tmp_json, '"PATIENT_TYPE_ALTER_ID":', 1) into tmp_begin FROM dual;
			if tmp_begin > 0 then
				SELECT INSTR(tmp_json, ',', tmp_begin) into tmp_end FROM dual;
				SELECT SUBSTR(tmp_json, tmp_begin, tmp_end - tmp_begin + 1) into tmp_text FROM dual; 
				UPDATE his_sere_serv t SET json_patient_type_alter = REPLACE(t.json_patient_type_alter, tmp_text, '') where id = tmp_id;
				UPDATE his_sere_serv t SET json_patient_type_alter = REPLACE(t.json_patient_type_alter, ',"HIS_PATIENT_TYPE_ALTER":null', '') where id = tmp_id;
			end if;
        end;
     end loop;
     close c_sere_servs;
	 commit;
END;
