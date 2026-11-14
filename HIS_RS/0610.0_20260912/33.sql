DECLARE
  v_sql   CLOB := EMPTY_CLOB();
  v_cnt   NUMBER;
BEGIN
  v_sql := '';
    v_sql := v_sql || 'CREATE OR REPLACE VIEW V_HIS_SERE_SERV_GPBL ' || CHR(10);
    v_sql := v_sql || 'AS SELECT ' || CHR(10);
    v_sql := v_sql || '  SS.ID, ' || CHR(10);
    v_sql := v_sql || '  SS.SERVICE_REQ_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.SERVICE_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_SERVICE_TYPE_ID, ' || CHR(10);
    v_sql := v_sql || '  SRQ.SERVICE_REQ_TYPE_ID, ' || CHR(10);
    v_sql := v_sql || '  SRQ.SERVICE_REQ_STT_ID, ' || CHR(10);
    v_sql := v_sql || '  SRQ.SERVICE_REQ_CODE, ' || CHR(10);
    v_sql := v_sql || '  SRQ.TDL_PATIENT_ID, ' || CHR(10);
    v_sql := v_sql || '  SSE.TDL_TREATMENT_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_REQUEST_DEPARTMENT_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_REQUEST_ROOM_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_EXECUTE_ROOM_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_EXECUTE_DEPARTMENT_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.PATIENT_TYPE_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.EKIP_ID, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_INTRUCTION_TIME, ' || CHR(10);
    v_sql := v_sql || '  NVL(SSE.BEGIN_TIME, SRQ.START_TIME) AS BEGIN_TIME, ' || CHR(10);
    v_sql := v_sql || '  SSE.END_TIME, ' || CHR(10);
    v_sql := v_sql || '  SSE.RESULT_READ_TIME, ' || CHR(10);
    v_sql := v_sql || '  SSE.GPBL_STORE_CODE, ' || CHR(10);
    v_sql := v_sql || '  SRQ.TDL_PATIENT_CODE, ' || CHR(10);
    v_sql := v_sql || '  SRQ.TDL_TREATMENT_CODE, ' || CHR(10);
    v_sql := v_sql || '  SRQ.TDL_PATIENT_NAME, ' || CHR(10);
    v_sql := v_sql || '  SRQ.TDL_PATIENT_DOB, ' || CHR(10);
    v_sql := v_sql || '  SRQ.TDL_PATIENT_GENDER_NAME, ' || CHR(10);
    v_sql := v_sql || '  NVL( ' || CHR(10);
    v_sql := v_sql || '    (SELECT LISTAGG(EKUS.USERNAME, '' / '') WITHIN GROUP (ORDER BY EKUS.ID) ' || CHR(10);
    v_sql := v_sql || '       FROM HIS_EKIP_USER EKUS ' || CHR(10);
    v_sql := v_sql || '       JOIN HIS_EXECUTE_ROLE EXRL ON EXRL.ID = EKUS.EXECUTE_ROLE_ID ' || CHR(10);
    v_sql := v_sql || '      WHERE EKUS.EKIP_ID = SS.EKIP_ID ' || CHR(10);
    v_sql := v_sql || '        AND EXRL.IS_SUBCLINICAL_RESULT = 1 ' || CHR(10);
    v_sql := v_sql || '        AND (EKUS.IS_DELETE IS NULL OR EKUS.IS_DELETE = 0)), ' || CHR(10);
    v_sql := v_sql || '    SSE.SUBCLINICAL_RESULT_USERNAME ' || CHR(10);
    v_sql := v_sql || '  ) AS RESULT_USERNAME, ' || CHR(10);
    v_sql := v_sql || '  SSE.CONCLUDE, ' || CHR(10);
    v_sql := v_sql || '  REDE.DEPARTMENT_CODE  AS REQUEST_DEPARTMENT_CODE, ' || CHR(10);
    v_sql := v_sql || '  REDE.DEPARTMENT_NAME  AS REQUEST_DEPARTMENT_NAME, ' || CHR(10);
    v_sql := v_sql || '  RERO.ROOM_CODE        AS REQUEST_ROOM_CODE, ' || CHR(10);
    v_sql := v_sql || '  RERO.ROOM_NAME        AS REQUEST_ROOM_NAME, ' || CHR(10);
    v_sql := v_sql || '  PATY.PATIENT_TYPE_CODE, ' || CHR(10);
    v_sql := v_sql || '  PATY.PATIENT_TYPE_NAME, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_SERVICE_CODE, ' || CHR(10);
    v_sql := v_sql || '  SS.TDL_SERVICE_NAME, ' || CHR(10);
    v_sql := v_sql || '  SRQ.EXECUTE_LOGINNAME, ' || CHR(10);
    v_sql := v_sql || '  SRQ.EXECUTE_USERNAME, ' || CHR(10);
    v_sql := v_sql || '  SSE.SUBCLINICAL_RESULT_LOGINNAME, ' || CHR(10);
    v_sql := v_sql || '  SSE.DESCRIPTION, ' || CHR(10);
    v_sql := v_sql || '  SSE.NOTE, ' || CHR(10);
    v_sql := v_sql || '  SS.AMOUNT, ' || CHR(10);
    v_sql := v_sql || '  SS.IS_NO_EXECUTE, ' || CHR(10);
    v_sql := v_sql || '  EXRO.ROOM_CODE        AS EXECUTE_ROOM_CODE, ' || CHR(10);
    v_sql := v_sql || '  EXRO.ROOM_NAME        AS EXECUTE_ROOM_NAME, ' || CHR(10);
    v_sql := v_sql || '  STE.SERVICE_TYPE_CODE, ' || CHR(10);
    v_sql := v_sql || '  STE.SERVICE_TYPE_NAME ' || CHR(10);
    v_sql := v_sql || 'FROM HIS_SERE_SERV SS ' || CHR(10);
    v_sql := v_sql || 'JOIN      HIS_SERVICE_REQ   SRQ  ON SRQ.ID  = SS.SERVICE_REQ_ID ' || CHR(10);
    v_sql := v_sql || 'JOIN      HIS_SERVICE_TYPE  STE  ON STE.ID  = SS.TDL_SERVICE_TYPE_ID ' || CHR(10);
    v_sql := v_sql || 'LEFT JOIN HIS_SERE_SERV_EXT SSE  ON SSE.SERE_SERV_ID = SS.ID ' || CHR(10);
    v_sql := v_sql || 'LEFT JOIN HIS_PATIENT_TYPE  PATY ON PATY.ID = SS.PATIENT_TYPE_ID ' || CHR(10);
    v_sql := v_sql || 'LEFT JOIN HIS_DEPARTMENT    REDE ON REDE.ID = SS.TDL_REQUEST_DEPARTMENT_ID ' || CHR(10);
    v_sql := v_sql || 'LEFT JOIN V_HIS_ROOM        RERO ON RERO.ID = SS.TDL_REQUEST_ROOM_ID ' || CHR(10);
    v_sql := v_sql || 'LEFT JOIN V_HIS_ROOM        EXRO ON EXRO.ID = SS.TDL_EXECUTE_ROOM_ID ' || CHR(10);
    v_sql := v_sql || 'WHERE SS.IS_DELETE = 0 ' || CHR(10);
    v_sql := v_sql || '  AND SS.SERVICE_REQ_ID IS NOT NULL ' || CHR(10);

  EXECUTE IMMEDIATE v_sql;

  SELECT COUNT(*) INTO v_cnt
  FROM   user_constraints
  WHERE  table_name = 'V_HIS_SERE_SERV_GPBL'
  AND    constraint_type = 'P';

  IF v_cnt = 0 THEN
    EXECUTE IMMEDIATE
      'ALTER VIEW V_HIS_SERE_SERV_GPBL ADD CONSTRAINT V_HIS_SERE_SERV_GPBL_PK PRIMARY KEY (ID) DISABLE';
  END IF;

  SELECT COUNT(*) INTO v_cnt
  FROM   all_objects
  WHERE  owner = 'HIS_RS'
  AND    object_name = 'V_HIS_SERE_SERV_GPBL'
  AND    object_type = 'VIEW'
  AND    status = 'VALID';

  IF v_cnt <> 1 THEN
    RAISE_APPLICATION_ERROR(-20010, 'V_HIS_SERE_SERV_GPBL khong VALID sau khi tao.');
  END IF;

  SELECT COUNT(*) INTO v_cnt
  FROM   user_constraints
  WHERE  table_name = 'V_HIS_SERE_SERV_GPBL'
  AND    constraint_type = 'P';

  IF v_cnt = 0 THEN
    RAISE_APPLICATION_ERROR(-20011, 'V_HIS_SERE_SERV_GPBL thieu PRIMARY KEY.');
  END IF;
END;
/
