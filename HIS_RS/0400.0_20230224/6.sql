DECLARE
    tmp_moi_benh_nhan VARCHAR2(4000);
    tmp_co_doc_ten_benh_nhan VARCHAR2(4000);
	tmp_new_key_value VARCHAR2(4000);
	V_KEY_VALUE VARCHAR2(4000);
BEGIN
    select NVL(value, default_value) into tmp_moi_benh_nhan
	from his_config config
	where config.key = 'EXE.CALL_PATIENT.MOI_BENH_NHAN';
   
    select value into V_KEY_VALUE
	from his_config config
	where config.key = 'HIS.EXECUTE_ROOM.CALL_PATIENT_NAME__DISABLE';

IF V_KEY_VALUE != EMPTY_CLOB() THEN
      tmp_co_doc_ten_benh_nhan := TO_NUMBER(V_KEY_VALUE);
    ELSE
      SELECT DEFAULT_VALUE INTO V_KEY_VALUE FROM HIS_CONFIG WHERE KEY = 'HIS.EXECUTE_ROOM.CALL_PATIENT_NAME__DISABLE';
      IF V_KEY_VALUE != EMPTY_CLOB() THEN
        tmp_co_doc_ten_benh_nhan := TO_NUMBER(V_KEY_VALUE);
      ELSE
        tmp_co_doc_ten_benh_nhan := 0;
      END IF;
    END IF;
   
        tmp_new_key_value := tmp_moi_benh_nhan || ',';
        
            if tmp_co_doc_ten_benh_nhan = '0' then
                tmp_new_key_value := tmp_new_key_value || ' ' ||'<#PATIENT_NAME;>';
            end if;
            tmp_new_key_value := tmp_new_key_value || ' ' ||'vào <#GATE_NAME;> phòng <#ROOM_NAME;> để làm thủ tục thanh toán';
            
        
        update his_config
        set value = tmp_new_key_value
		where key = 'HIS.TRANSACTION_ROOM.CALL_PATIENT_FORMAT';
        commit;
END;