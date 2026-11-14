DECLARE
    tmp_moi_benh_nhan VARCHAR2(4000);
    tmp_den VARCHAR2(4000);
    tmp_stt VARCHAR2(4000);
    tmp_namsinh VARCHAR2(4000);
    
    tmp_co_doc_ten_benh_nhan VARCHAR2(4000);
    tmp_co_doc_nam_sinh VARCHAR2(4000);
    
    tmp_old_key_value VARCHAR2(4000);
	tmp_new_key_value VARCHAR2(4000);
BEGIN
    select NVL(value, default_value) into tmp_moi_benh_nhan
	from his_config config
	where config.key = 'EXE.CALL_PATIENT.MOI_BENH_NHAN';
    
    select NVL(value, default_value) into tmp_den
	from his_config config
	where config.key = 'EXE.CALL_PATIENT.DEN';
    
    select NVL(value, default_value) into tmp_stt
	from his_config config
	where config.key = 'EXE.CALL_PATIENT.CO_STT';
    
    select NVL(value, default_value) into tmp_namsinh
	from his_config config
	where config.key = 'HIS.CALL_PATIENT.DOB_YEAR';
    
    select NVL(value, default_value) into tmp_co_doc_ten_benh_nhan
	from his_config config
	where config.key = 'HIS.EXECUTE_ROOM.CALL_PATIENT_NAME__DISABLE';
    
    select NVL(value, default_value) into tmp_co_doc_nam_sinh
	from his_config config
	where config.key = 'HIS.CALL_PATIENT.IS_DOB_YEAR';
    
	select NVL(case when dbms_lob.getlength(value) = 0 then NULL else value end,default_value) into tmp_old_key_value
	from his_config config
	where config.key = 'HIS.EXECUTE_ROOM.CALL_PATIENT_FORMAT';
    
	if tmp_old_key_value is not NULL then
        tmp_new_key_value := tmp_moi_benh_nhan || ',';
        if tmp_old_key_value = '1' then
            if tmp_co_doc_ten_benh_nhan = '0' then
                tmp_new_key_value := tmp_new_key_value || ' ' ||'<#PATIENT_NAME;>';
            end if;
            tmp_new_key_value := tmp_new_key_value || ' ' || tmp_stt || ' ' || '<#NUM_ORDER;>' || ' ' || tmp_den || ' ' || '<#ROOM_NAME;>';
        elsif tmp_old_key_value = '2' then
            if tmp_co_doc_ten_benh_nhan = '0' then
                tmp_new_key_value := tmp_new_key_value || ' ' ||'<#PATIENT_NAME;>';
            end if;
            if tmp_co_doc_nam_sinh = '1' then
                tmp_new_key_value := tmp_new_key_value || ' ' || tmp_namsinh || ' ' ||'<#YOB;>';
            end if;
            tmp_new_key_value := tmp_new_key_value || ' ' || tmp_den || ' ' || '<#ROOM_NAME;>';
        elsif tmp_old_key_value = '3' then
            if tmp_co_doc_ten_benh_nhan = '0' then
                tmp_new_key_value := tmp_new_key_value || ' ' ||'<#PATIENT_NAME;>';
            end if;
            tmp_new_key_value := tmp_new_key_value || ' ' || tmp_stt || ' ' || '<#NUM_ORDER;>';
            if tmp_co_doc_nam_sinh = '1' then
                tmp_new_key_value := tmp_new_key_value || ' ' || tmp_namsinh || ' ' ||'<#YOB;>';
            end if;
            tmp_new_key_value := tmp_new_key_value || ' ' || tmp_den || ' ' || '<#ROOM_NAME;>';
        end if;
        
        update his_config
        set value = tmp_new_key_value
		where key = 'HIS.EXECUTE_ROOM.CALL_PATIENT_FORMAT';
        commit;
	end if;
END;