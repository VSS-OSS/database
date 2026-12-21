-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/45.sql (r13167, nampp, Nov 19)
-- hkpro 106.sql da them 4 cot; file nay chi bo sung COMMENT (cot da co thi bo qua).
-- Viec 62129 - Canh bao chuyen kham phong kham chuyen de theo ICD (MOS r148619, khainq 17/11/2026).
-- MOS.EFMODEL HIS_EXECUTE_ROOM/V_HIS_EXECUTE_ROOM da them 4 cot nhung chua co script DB.
-- Thieu cot thi MOS lay V_HIS_EXECUTE_ROOM tra rong -> man Chi dinh dich vu chi con dich vu giuong.
-- Chi them cot con thieu. Chay lai nhieu lan an toan.
DECLARE
    PROCEDURE ADD_COL(p_col VARCHAR2, p_type VARCHAR2, p_comment VARCHAR2) IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count
          FROM ALL_TAB_COLUMNS
         WHERE OWNER = 'HIS_RS' AND TABLE_NAME = 'HIS_EXECUTE_ROOM' AND COLUMN_NAME = p_col;
        IF v_count = 0 THEN
            EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_EXECUTE_ROOM ADD (' || p_col || ' ' || p_type || ')';
        END IF;
        EXECUTE IMMEDIATE 'COMMENT ON COLUMN HIS_RS.HIS_EXECUTE_ROOM.' || p_col || ' IS ''' || p_comment || '''';
    END;
BEGIN
    ADD_COL('ADD_EXAM_ICD_CODES', 'VARCHAR2(4000)', 'Ma ICD canh bao chuyen kham den phong chuyen de nay, ngan cach boi dau ; (so khop dung ma)');
    ADD_COL('ADD_EXAM_WARNING_ROOM_IDS', 'VARCHAR2(4000)', 'ROOM_ID cac phong kham duoc canh bao, ngan cach boi dau ,');
    ADD_COL('ADD_EXAM_ICD_OPTION', 'NUMBER(2)', 'Vi tri ICD: 1-Chan doan chinh; 2-Chan doan phu; 3-Ca hai');
    ADD_COL('ADD_EXAM_TIMES', 'VARCHAR2(4000)', 'Lich ap dung: thu|HHmm|HHmm;... (1-Chu nhat, 2-Thu 2 ... 7-Thu 7)');
END;
/
