-- =============================================================================
-- 21.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 5
-- Ngay   : 2026-07-28
--
-- MUC DICH: TRIGGER MIRROR - trigger chep so the sang bang khac.
--
-- BAY THU TU: neu noi bang NGUON truoc ma bang DICH con 15, thi trigger UPDATE
-- se nem ORA-12899 va ROLLBACK LUON GIAO DICH GOC. Nghia la sau khi noi mot
-- bang le, chinh nghiep vu ghi vao bang do bat dau fail - va nguoi dung thay
-- loi o cho khong lien quan gi den bang vua sua.
-- => Phai noi CA CHUM trong CUNG mot cua so.
--
-- DA BIET: COS_RS co trigger COS_BHYT_5 chep so the sang COS_PEOPLE
--          (Database\COS_RS\0036.0_20210508\2_COS_BHYT_5.sql:6-7,10-11).
--          Do la ly do COS_BHYT + COS_PEOPLE + COS_REGISTER phai noi cung luc.
--
-- KHAC GI 18.sql: 18.sql tim trigger nhac COT AO (van de cua cua so drop).
--                 File nay tim trigger nhac SO THE (van de thu tu giua cac bang).
--                 Hai muc dich khac nhau, doc ca hai.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
-- BAT BUOC chay bang "Run Script" (F5).
--
-- LUU Y: file nay doc than trigger qua DBA_SOURCE (VARCHAR2, an toan) chu khong
--        qua DBA_TRIGGERS.TRIGGER_BODY (LONG). Gioi han 400 dong dau moi trigger
--        va 32000 ky tu - trigger dai hon se bi doc thieu. Neu nghi ngo thi doc
--        tay bang DBMS_METADATA.GET_DDL('TRIGGER','<TEN>','<OWNER>').
--
-- KY VONG: moi dong tra ve phai DOC TAY xem trigger do CHEP sang bang nao.
--          Danh sach bang do la mot CHUM phai noi cung luc.
-- =============================================================================

BEGIN
  DBMS_OUTPUT.ENABLE(NULL);
END;
/

DECLARE
  v_body VARCHAR2(32767);
  v_hits PLS_INTEGER := 0;
BEGIN
  DBMS_OUTPUT.PUT_LINE('--- Trigger co nhac so the ---');
  FOR t IN (SELECT owner, trigger_name, table_owner, table_name,
                   trigger_type, triggering_event, status
            FROM   all_triggers
            WHERE  owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                 'OLAPSYS','WMSYS')
            ORDER  BY owner, table_name, trigger_name)
  LOOP
    v_body := NULL;
    FOR s IN (SELECT text FROM all_source
              WHERE owner = t.owner AND name = t.trigger_name
              AND   type = 'TRIGGER' AND ROWNUM <= 400)
    LOOP
      v_body := SUBSTR(v_body || s.text, 1, 32000);
    END LOOP;

    IF v_body IS NOT NULL
       AND (   UPPER(v_body) LIKE '%HEIN_CARD%'
            OR UPPER(v_body) LIKE '%BHYT_NUMBER%')
    THEN
      v_hits := v_hits + 1;
      DBMS_OUTPUT.PUT_LINE(t.owner || '.' || t.trigger_name ||
                           '  ON ' || t.table_owner || '.' || t.table_name ||
                           '  (' || t.triggering_event || ', ' || t.status || ')');
    END IF;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('=> HET 21.sql. Tong: ' || v_hits ||
                       ' trigger nhac so the.');
  DBMS_OUTPUT.PUT_LINE('   Doc tung cai xem no CHEP sang bang nao -> chum do'
                    || ' phai noi cung luc, khong noi le tung bang.');
  DBMS_OUTPUT.PUT_LINE('   Thay dong "HET 21.sql" nghia la file da chay xong.');
END;

-- =============================================================================
-- SAU KHI CHAY: voi moi trigger tra ve, doc than no de xac dinh:
--   - no chep so the tu bang nao sang bang nao
--   - hai bang do co cung nam trong danh sach 12.sql khong
--   Neu bang dich KHONG nam trong ke hoach noi rong thi day la lo: nguon 17,
--   dich 15, trigger fail. Phai bo sung bang dich vao ke hoach.
-- =============================================================================
