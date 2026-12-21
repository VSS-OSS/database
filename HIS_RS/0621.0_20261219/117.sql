-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/48.sql (r13168, nampp, Nov 19)
-- hkpro 107.sql da them cot; file nay bo sung COMMENT.
-- Viec 61142 - KSK lai xe Mau 5 TT 36/2024 dung chung HIS_KSK_PRO_DRIVER voi Mau 6 (MOS r148611, khainq 11/11/2026).
-- 38.sql moi them KSK_FORM_TYPE + UK1; 12 cot Mau 5 trong MOS.EFMODEL chua co script DB. Kieu + comment lay theo DB test HISPRO.
-- Thieu cot thi MOS doc HIS_KSK_PRO_DRIVER loi/rong (ca Mau 5 lan Mau 6).
-- Chi them cot con thieu. Chay lai nhieu lan an toan.
DECLARE
    PROCEDURE ADD_COL(p_col VARCHAR2, p_type VARCHAR2, p_comment VARCHAR2) IS
        v_cnt NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_cnt
          FROM ALL_TAB_COLUMNS
         WHERE OWNER = 'HIS_RS' AND TABLE_NAME = 'HIS_KSK_PRO_DRIVER' AND COLUMN_NAME = p_col;
        IF v_cnt = 0 THEN
            EXECUTE IMMEDIATE 'ALTER TABLE HIS_RS.HIS_KSK_PRO_DRIVER ADD (' || p_col || ' ' || p_type || ')';
        END IF;
        EXECUTE IMMEDIATE 'COMMENT ON COLUMN HIS_RS.HIS_KSK_PRO_DRIVER.' || p_col || ' IS ''' || p_comment || '''';
    END;
BEGIN
    ADD_COL('LICENSE_ISSUE_TYPE', 'NUMBER(2)', 'Mau 5 - Hinh thuc cap GPLX: 1 cap moi, 2 cap doi, 3 cap lai');
    ADD_COL('EXAM_TWO_EYESIGHT', 'VARCHAR2(500)', 'Mau 5 - Thi luc hai mat khong kinh');
    ADD_COL('EXAM_TWO_EYESIGHT_GLASS', 'VARCHAR2(500)', 'Mau 5 - Thi luc hai mat co kinh');
    ADD_COL('EXAM_EYEFIELD_HORI_NORMAL', 'VARCHAR2(500)', 'Mau 5 - Thi truong ngang hai mat: binh thuong');
    ADD_COL('EXAM_EYEFIELD_HORI_LIMIT', 'VARCHAR2(500)', 'Mau 5 - Thi truong ngang hai mat: han che');
    ADD_COL('EXAM_EYEFIELD_VERT_NORMAL', 'VARCHAR2(500)', 'Mau 5 - Thi truong dung: binh thuong');
    ADD_COL('EXAM_EYEFIELD_VERT_LIMIT', 'VARCHAR2(500)', 'Mau 5 - Thi truong dung: han che');
    ADD_COL('EXAM_EYECOLOR_IS_NORMAL', 'NUMBER(2)', 'Mau 5 - Sac giac binh thuong (1 = co)');
    ADD_COL('EXAM_EYECOLOR_IS_BLIND', 'NUMBER(2)', 'Mau 5 - Mu mau toan bo (1 = co)');
    ADD_COL('EXAM_EYECOLOR_IS_BLIND_RED', 'NUMBER(2)', 'Mau 5 - Mu mau do (1 = co)');
    ADD_COL('EXAM_EYECOLOR_IS_BLIND_GREEN', 'NUMBER(2)', 'Mau 5 - Mu mau xanh la cay (1 = co)');
    ADD_COL('EXAM_EYECOLOR_IS_BLIND_YELOW', 'NUMBER(2)', 'Mau 5 - Mu mau vang (1 = co)');
END;
/
