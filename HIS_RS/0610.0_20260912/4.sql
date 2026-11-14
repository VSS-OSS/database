DECLARE
  v_len      NUMBER;
  v_expr1    VARCHAR2(32767);
  v_expr2    VARCHAR2(32767);
  v_cnt      NUMBER;
BEGIN
  SELECT data_length INTO v_len
  FROM   all_tab_columns
  WHERE  owner = 'HIS_RS'
  AND    table_name = 'HIS_SERE_SERV'
  AND    column_name = 'HEIN_CARD_NUMBER';

  SELECT COUNT(*) INTO v_cnt
  FROM   all_tab_cols
  WHERE  owner = 'HIS_RS'
  AND    table_name = 'HIS_SERE_SERV'
  AND    virtual_column = 'YES'
  AND    column_name IN ('VIR_PATIENT_PRICE_BHYT','VIR_TOTAL_PATIENT_PRICE_BHYT');

  IF v_len >= 17 AND v_cnt = 2 THEN
    DBMS_OUTPUT.PUT_LINE('SKIP: HIS_SERE_SERV.HEIN_CARD_NUMBER da la ' || v_len);
    RETURN;
  END IF;

  IF v_len >= 17 AND v_cnt <> 2 THEN
    RAISE_APPLICATION_ERROR(-20005,
      'DUNG LAI: cot that da len ' || v_len || ' nhung chi con ' || v_cnt ||
      ' cot ao thay vi 2. Lan chay truoc da hong giua chung. Phai ADD LAI cot ao bang tay ' ||
      'lay bieu thuc tu 0232.0_20200410 file 11.sql truoc khi lam viec khac.');
  END IF;

  SELECT COUNT(*) INTO v_cnt
  FROM   all_tab_cols
  WHERE  owner = 'HIS_RS'
  AND    table_name = 'HIS_SERE_SERV'
  AND    virtual_column = 'YES'
  AND    column_name IN ('VIR_PATIENT_PRICE_BHYT','VIR_TOTAL_PATIENT_PRICE_BHYT');

  IF v_cnt <> 2 THEN
    RAISE_APPLICATION_ERROR(-20001,
      'Dung: tim thay ' || v_cnt || ' cot ao thay vi 2. Kiem tra thu cong truoc khi chay tiep.');
  END IF;

  FOR c IN (SELECT column_name, data_default
            FROM   all_tab_cols
            WHERE  owner = 'HIS_RS'
            AND    table_name = 'HIS_SERE_SERV'
            AND    virtual_column = 'YES'
            AND    column_name IN ('VIR_PATIENT_PRICE_BHYT','VIR_TOTAL_PATIENT_PRICE_BHYT'))
  LOOP
    IF c.column_name = 'VIR_PATIENT_PRICE_BHYT' THEN
      v_expr1 := c.data_default;
    ELSE
      v_expr2 := c.data_default;
    END IF;
  END LOOP;

  IF v_expr1 IS NULL OR v_expr2 IS NULL
     OR LENGTH(v_expr1) < 100 OR LENGTH(v_expr2) < 100 THEN
    RAISE_APPLICATION_ERROR(-20002,
      'Dung: khong doc du bieu thuc cot ao (' ||
      NVL(LENGTH(v_expr1),0) || '/' || NVL(LENGTH(v_expr2),0) || '). Khong drop gi ca.');
  END IF;

  DBMS_OUTPUT.PUT_LINE('VIR_PATIENT_PRICE_BHYT       len=' || LENGTH(v_expr1));
  DBMS_OUTPUT.PUT_LINE('VIR_TOTAL_PATIENT_PRICE_BHYT len=' || LENGTH(v_expr2));

  DBMS_OUTPUT.PUT_LINE('--- LUU 2 DONG DUOI DAY LAI TRUOC KHI CHAY TIEP ---');
  DBMS_OUTPUT.PUT_LINE('ALTER TABLE HIS_RS.HIS_SERE_SERV ADD (VIR_PATIENT_PRICE_BHYT AS (' || v_expr1 || '));');
  DBMS_OUTPUT.PUT_LINE('ALTER TABLE HIS_RS.HIS_SERE_SERV ADD (VIR_TOTAL_PATIENT_PRICE_BHYT AS (' || v_expr2 || '));');
  DBMS_OUTPUT.PUT_LINE('--- HET PHAN CAN LUU ---');

  EXECUTE IMMEDIATE 'ALTER SESSION SET DDL_LOCK_TIMEOUT = 600';
  EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_SERE_SERV DROP (VIR_PATIENT_PRICE_BHYT)';
  EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_SERE_SERV DROP (VIR_TOTAL_PATIENT_PRICE_BHYT)';

  BEGIN
    EXECUTE IMMEDIATE
      'ALTER TABLE HIS_RS.HIS_SERE_SERV MODIFY (HEIN_CARD_NUMBER VARCHAR2(17 BYTE))';

    EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_SERE_SERV ADD (VIR_PATIENT_PRICE_BHYT AS (' || v_expr1 || '))';
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_SERE_SERV ADD (VIR_TOTAL_PATIENT_PRICE_BHYT AS (' || v_expr2 || '))';
  EXCEPTION
    WHEN OTHERS THEN
      BEGIN
        EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_SERE_SERV ADD (VIR_PATIENT_PRICE_BHYT AS (' || v_expr1 || '))';
      EXCEPTION WHEN OTHERS THEN NULL;
      END;
      BEGIN
        EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_SERE_SERV ADD (VIR_TOTAL_PATIENT_PRICE_BHYT AS (' || v_expr2 || '))';
      EXCEPTION WHEN OTHERS THEN NULL;
      END;
      DBMS_OUTPUT.PUT_LINE('LOI: da co gang ADD LAI 2 cot ao. Kiem tra lai bang cau dem cot ao.');
      RAISE;
  END;

  SELECT COUNT(*) INTO v_cnt
  FROM   all_tab_cols
  WHERE  owner = 'HIS_RS'
  AND    table_name = 'HIS_SERE_SERV'
  AND    virtual_column = 'YES'
  AND    column_name IN ('VIR_PATIENT_PRICE_BHYT','VIR_TOTAL_PATIENT_PRICE_BHYT');

  IF v_cnt <> 2 THEN
    RAISE_APPLICATION_ERROR(-20003, 'Cot ao chua add lai du: ' || v_cnt || '/2');
  END IF;

  DBMS_OUTPUT.PUT_LINE('OK: cot that len 17, 2 cot ao da add lai.');
END;
/
