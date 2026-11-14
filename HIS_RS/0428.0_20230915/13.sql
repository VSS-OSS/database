DECLARE
    CONFIG_VALUE CLOB;
    v_value NUMBER := 1;
BEGIN

    SELECT VALUE INTO CONFIG_VALUE 
    FROM HIS_CONFIG 
    WHERE Key = 'HIS.Desktop.WarningOverTotalPatientPrice__IsCheck';

    IF CONFIG_VALUE = TO_CLOB(TO_CHAR(v_value)) THEN
        UPDATE HIS_TREATMENT_TYPE 
        SET FEE_DEBT_OPTION = 1 
        WHERE ID = 3;
    END IF;
    
    COMMIT;
END;