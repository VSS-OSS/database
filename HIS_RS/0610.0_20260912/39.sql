DECLARE
  v_len NUMBER;
BEGIN
  SELECT data_length INTO v_len
  FROM   all_tab_columns
  WHERE  owner = 'HIS_RS'
  AND    table_name = 'HIS_SERE_SERV'
  AND    column_name = 'HEIN_CARD_NUMBER';

  IF v_len < 17 THEN
    RAISE_APPLICATION_ERROR(-20004, 'Cot HIS_SERE_SERV chua len 17, khong duoc ALTER TYPE.');
  END IF;

  FOR t IN (SELECT a.attr_name, a.length
            FROM   all_type_attrs a
            WHERE  a.owner = 'HIS_RS'
            AND    a.type_name = 'T_HIS_SERE_SERV'
            AND    a.attr_name = 'HEIN_CARD_NUMBER'
            AND    a.length < 17)
  LOOP
    EXECUTE IMMEDIATE
      'ALTER TYPE HIS_RS.T_HIS_SERE_SERV MODIFY ATTRIBUTE (HEIN_CARD_NUMBER VARCHAR2(17 BYTE)) CASCADE';
    DBMS_OUTPUT.PUT_LINE('ALTER TYPE xong.');
  END LOOP;
END;
/
