-- Dong bo tu SVN Database HIS_RS/0619.0_20261121/6.sql (r13176, dieplv1, Nov 21)
-- Thay cho phan A cua SVN 0620.0_20261205/6.sql (cung 5 index FK tren HIS_SERVICE_REQ).
-- Ban goc: HIS_RS 0619.0/6.sql
-- Index cho 5 FK chua co index tren HIS_SERVICE_REQ.
-- Ly do: xoa dong o bang cha (HIS_REHA_SUM, ...) khi cot FK ben con khong co
-- index -> Oracle khoa ca bang HIS_SERVICE_REQ -> enq: TM - contention
-- (AWR 18/11/2026 tai vien: 86% DB time).
-- Chay lai nhieu lan khong loi:
--   - da co index bat dau bang cot FK thi bo qua;
--   - ten HIS_SERVICE_REQ_INDEXnn da bi dung thi lay so trong ke tiep;
--   - tao ONLINE, ban Standard Edition (ORA-00439) thi tao thuong.
-- Nen chay ngoai gio cao diem.
DECLARE
  TYPE t_cols IS TABLE OF VARCHAR2(30);
  v_cols t_cols := t_cols('REHA_SUM_ID', 'TEST_SAMPLE_TYPE_ID', 'PRIORITY_TYPE_ID',
                          'PAAN_POSITION_ID', 'PAAN_LIQUID_ID');
  v_no   NUMBER := 73;
  v_cnt  NUMBER;
  v_name VARCHAR2(30);
  e_no_online EXCEPTION;
  PRAGMA EXCEPTION_INIT(e_no_online, -439);
BEGIN
  FOR i IN 1 .. v_cols.COUNT LOOP
    SELECT COUNT(*) INTO v_cnt
    FROM user_ind_columns
    WHERE table_name = 'HIS_SERVICE_REQ'
      AND column_name = v_cols(i)
      AND column_position = 1;

    IF v_cnt = 0 THEN
      LOOP
        v_name := 'HIS_SERVICE_REQ_INDEX' || v_no;
        SELECT COUNT(*) INTO v_cnt FROM user_objects WHERE object_name = v_name;
        EXIT WHEN v_cnt = 0;
        v_no := v_no + 1;
      END LOOP;

      BEGIN
        EXECUTE IMMEDIATE 'CREATE INDEX ' || v_name || ' ON HIS_SERVICE_REQ (' || v_cols(i) || ' ASC) ONLINE';
      EXCEPTION
        WHEN e_no_online THEN
          EXECUTE IMMEDIATE 'CREATE INDEX ' || v_name || ' ON HIS_SERVICE_REQ (' || v_cols(i) || ' ASC)';
      END;
      v_no := v_no + 1;
    END IF;
  END LOOP;
END;
/
