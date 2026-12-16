-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/47.sql (r13168, nampp, Nov 19)
-- hkpro 107.sql da them cot; file nay bo sung index IDX_HIS_APPOINTMENT_CCCD va COMMENT.
-- Viec 62017 - Dat lich kham iHanoi (MOS r148581, khainq 06/11/2026).
-- MOS.EFMODEL HIS_APPOINTMENT da them 7 cot nhung chua co script DB. Kieu + comment lay theo DB test HISPRO.
-- Thieu cot thi MOS doc HIS_APPOINTMENT loi/rong (hen kham, dat lich).
-- Chi them cot/index con thieu. Chay lai nhieu lan an toan.
DECLARE
    v_count NUMBER;
    PROCEDURE ADD_COL(p_col VARCHAR2, p_type VARCHAR2, p_comment VARCHAR2) IS
        v_cnt NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_cnt
          FROM ALL_TAB_COLUMNS
         WHERE OWNER = 'HIS_RS' AND TABLE_NAME = 'HIS_APPOINTMENT' AND COLUMN_NAME = p_col;
        IF v_cnt = 0 THEN
            EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_APPOINTMENT ADD (' || p_col || ' ' || p_type || ')';
        END IF;
        EXECUTE IMMEDIATE 'COMMENT ON COLUMN HIS_RS.HIS_APPOINTMENT.' || p_col || ' IS ''' || p_comment || '''';
    END;
BEGIN
    ADD_COL('CCCD_NUMBER', 'VARCHAR2(12)', 'So CCCD nguoi dat lich');
    ADD_COL('REGISTER_SOURCE', 'NUMBER(2)', 'Nguon dang ky: null/1 - kenh khac; 2 - app iHanoi');
    ADD_COL('EXAM_SERVICE_ID', 'NUMBER(19)', 'Dich vu kham da dat (HIS_SERVICE.ID)');
    ADD_COL('EXAM_ROOM_ID', 'NUMBER(19)', 'Phong kham da dat (HIS_ROOM.ID)');
    ADD_COL('HEIN_CARD_NUMBER', 'VARCHAR2(17)', 'So the BHYT nguoi dat lich (neu co)');
    ADD_COL('IS_HEIN', 'NUMBER(2)', '1: dat kham BHYT; null: kham dich vu');
    ADD_COL('TREATMENT_ID', 'NUMBER(19)', 'Ho so dieu tri tao ra khi Duyet kham (HIS_TREATMENT.ID)');

    SELECT COUNT(*) INTO v_count
      FROM ALL_IND_COLUMNS
     WHERE TABLE_OWNER = 'HIS_RS' AND TABLE_NAME = 'HIS_APPOINTMENT' AND COLUMN_NAME = 'CCCD_NUMBER' AND COLUMN_POSITION = 1;
    IF v_count = 0 THEN
        EXECUTE IMMEDIATE 'CREATE INDEX HIS_RS.IDX_HIS_APPOINTMENT_CCCD ON HIS_RS.HIS_APPOINTMENT (CCCD_NUMBER)';
    END IF;
END;
/
