-- TK-248 / vCong 62670: HIS_DEBATE.DISCUSSION (Y kien thao luan) VARCHAR2(2000) -> CLOB de chua du noi dung duyet hoi chan cua nhieu khoa.
-- Mot khoi duy nhat, chay lai bao nhieu lan cung duoc: cot da la CLOB thi bo qua, lan truoc dung giua chung thi lam tiep.
-- Khong tao lai V_HIS_DEBATE: view goi cot theo ten (khong GROUP BY/DISTINCT/UNION) nen tu bien dich lai voi cot CLOB.
-- Nen chay cung dot cap nhat MOS (HisSetup dung MOS luc chay SQL): bang bi khoa ngan luc chep du lieu va xoa cot cu.
-- Lam theo khuon HIS_RS/0621.0_20261219/146.sql (HTBC-269).

DECLARE
    TYPE T_NAMES IS TABLE OF VARCHAR2(128);
    C_NOTE CONSTANT VARCHAR2(12) := 'TK248 OFF:';
    V_TRIGGERS T_NAMES := T_NAMES();
    V_TYPE VARCHAR2(128);
    V_COPY NUMBER;
    V_MIRROR NUMBER;
    V_DIFF NUMBER;
    V_OFF PLS_INTEGER := 0;
    V_KEEP BOOLEAN := FALSE;
    V_NOTE VARCHAR2(4000);
    V_ERR VARCHAR2(2000);
BEGIN
    EXECUTE IMMEDIATE 'ALTER SESSION SET DDL_LOCK_TIMEOUT = 60';
    SELECT MAX(DATA_TYPE) INTO V_TYPE FROM USER_TAB_COLS WHERE TABLE_NAME = 'HIS_DEBATE' AND COLUMN_NAME = 'DISCUSSION';
    SELECT COUNT(1) INTO V_COPY FROM USER_TAB_COLS WHERE TABLE_NAME = 'HIS_DEBATE' AND COLUMN_NAME = 'DISCUSSION_CLOB';

    -- A run killed while triggers were off left their names in the comment of the copy column: turn them back on first
    IF V_COPY > 0 THEN
        SELECT MAX(COMMENTS) INTO V_NOTE FROM USER_COL_COMMENTS WHERE TABLE_NAME = 'HIS_DEBATE' AND COLUMN_NAME = 'DISCUSSION_CLOB';
        IF V_NOTE LIKE C_NOTE || '%' THEN
            FOR R IN (SELECT TRIGGER_NAME FROM USER_TRIGGERS WHERE TABLE_NAME = 'HIS_DEBATE' AND STATUS = 'DISABLED'
                       AND INSTR(',' || SUBSTR(V_NOTE, LENGTH(C_NOTE) + 1) || ',', ',' || TRIGGER_NAME || ',') > 0) LOOP
                BEGIN
                    EXECUTE IMMEDIATE 'ALTER TRIGGER "' || R.TRIGGER_NAME || '" ENABLE';
                EXCEPTION WHEN OTHERS THEN
                    RAISE_APPLICATION_ERROR(-20002, 'TK-248 chua bat lai duoc trigger "' || R.TRIGGER_NAME
                        || '" do lan chay truoc tat, hay chay lai file nay: ' || SUBSTR(SQLERRM, 1, 1000));
                END;
            END LOOP;
        END IF;
    END IF;

    IF V_TYPE = 'VARCHAR2' THEN
        BEGIN
            IF V_COPY = 0 THEN
                EXECUTE IMMEDIATE 'ALTER TABLE HIS_DEBATE ADD (DISCUSSION_CLOB CLOB)';
            END IF;
            -- Sessions still writing the old column: every write is mirrored into the copy until the old column is dropped
            EXECUTE IMMEDIATE 'CREATE OR REPLACE TRIGGER HIS_DEBATE_TK248'
                || ' BEFORE INSERT OR UPDATE OF DISCUSSION ON HIS_DEBATE FOR EACH ROW'
                || ' BEGIN :NEW.DISCUSSION_CLOB := :NEW.DISCUSSION; END;';
            -- Triggers the copy would fire are off while it runs (an update trigger would overwrite MODIFY_TIME of every row).
            -- Only enabled ones; triggers limited to UPDATE OF given columns never fire for the copy.
            SELECT T.TRIGGER_NAME BULK COLLECT INTO V_TRIGGERS FROM USER_TRIGGERS T
             WHERE T.TABLE_OWNER = USER AND T.TABLE_NAME = 'HIS_DEBATE' AND T.BASE_OBJECT_TYPE = 'TABLE'
               AND T.STATUS = 'ENABLED' AND T.TRIGGERING_EVENT LIKE '%UPDATE%' AND T.TRIGGER_NAME <> 'HIS_DEBATE_TK248'
               AND NOT EXISTS (SELECT 1 FROM USER_TRIGGER_COLS C
                                WHERE C.TABLE_OWNER = USER AND C.TABLE_NAME = 'HIS_DEBATE'
                                  AND C.TRIGGER_OWNER = USER AND C.TRIGGER_NAME = T.TRIGGER_NAME AND C.COLUMN_LIST = 'YES');
            IF V_TRIGGERS.COUNT > 0 THEN
                V_NOTE := C_NOTE;
                FOR I IN 1 .. V_TRIGGERS.COUNT LOOP
                    V_NOTE := V_NOTE || CASE WHEN I > 1 THEN ',' END || V_TRIGGERS(I);
                END LOOP;
                EXECUTE IMMEDIATE 'COMMENT ON COLUMN HIS_DEBATE.DISCUSSION_CLOB IS ''' || REPLACE(V_NOTE, '''', '''''') || '''';
            END IF;
            FOR I IN 1 .. V_TRIGGERS.COUNT LOOP
                EXECUTE IMMEDIATE 'ALTER TRIGGER "' || V_TRIGGERS(I) || '" DISABLE';
                V_OFF := I;
            END LOOP;
            -- DDL commits, so the table lock is taken after the last DDL and held until COMMIT
            EXECUTE IMMEDIATE 'LOCK TABLE HIS_DEBATE IN EXCLUSIVE MODE WAIT 60';
            EXECUTE IMMEDIATE 'UPDATE HIS_DEBATE SET DISCUSSION_CLOB = DISCUSSION'
                || ' WHERE DISCUSSION IS NOT NULL OR DISCUSSION_CLOB IS NOT NULL';
            -- Values come from VARCHAR2(2000), so TO_CHAR of the copy always fits (and no DBMS_LOB grant is needed)
            EXECUTE IMMEDIATE 'SELECT COUNT(1) FROM HIS_DEBATE'
                || ' WHERE (DISCUSSION IS NULL AND DISCUSSION_CLOB IS NOT NULL)'
                || ' OR (DISCUSSION IS NOT NULL AND (DISCUSSION_CLOB IS NULL'
                || ' OR TO_CHAR(DISCUSSION_CLOB) <> DISCUSSION))' INTO V_DIFF;
            IF V_DIFF > 0 THEN
                RAISE_APPLICATION_ERROR(-20001, V_DIFF || ' dong chep sang CLOB bi lech');
            END IF;
            COMMIT;
        EXCEPTION WHEN OTHERS THEN
            V_ERR := SUBSTR(SQLERRM, 1, 1000);
            ROLLBACK;
        END;
        FOR I IN 1 .. V_OFF LOOP
            BEGIN
                EXECUTE IMMEDIATE 'ALTER TRIGGER "' || V_TRIGGERS(I) || '" ENABLE';
            EXCEPTION WHEN OTHERS THEN
                V_KEEP := TRUE;
                V_ERR := SUBSTR(V_ERR || ' | chua bat lai duoc trigger "' || V_TRIGGERS(I) || '", chay lai file nay se bat lai: '
                    || SUBSTR(SQLERRM, 1, 300), 1, 1800);
            END;
        END LOOP;
        IF V_ERR IS NULL THEN
            -- The copy takes over the comment of the old column, which also clears the trigger names
            SELECT MAX(COMMENTS) INTO V_NOTE FROM USER_COL_COMMENTS WHERE TABLE_NAME = 'HIS_DEBATE' AND COLUMN_NAME = 'DISCUSSION';
            BEGIN
                EXECUTE IMMEDIATE 'COMMENT ON COLUMN HIS_DEBATE.DISCUSSION_CLOB IS ''' || REPLACE(V_NOTE, '''', '''''') || '''';
                -- From here to the rename, writes fail (mirror trigger invalid, then column missing) instead of being lost
                EXECUTE IMMEDIATE 'ALTER TABLE HIS_DEBATE DROP COLUMN DISCUSSION';
            EXCEPTION WHEN OTHERS THEN
                V_ERR := SUBSTR(SQLERRM, 1, 1000);
            END;
        END IF;
        IF V_ERR IS NOT NULL THEN
            -- Put the table back as it was. What cannot be undone now is picked up by the next run.
            -- The copy column goes only after the mirror trigger: a trigger left on a missing column would break every write.
            BEGIN
                EXECUTE IMMEDIATE 'DROP TRIGGER HIS_DEBATE_TK248';
            EXCEPTION WHEN OTHERS THEN
                IF SQLCODE <> -4080 THEN
                    V_KEEP := TRUE;
                END IF;
            END;
            IF NOT V_KEEP THEN
                BEGIN
                    EXECUTE IMMEDIATE 'ALTER TABLE HIS_DEBATE DROP COLUMN DISCUSSION_CLOB';
                EXCEPTION WHEN OTHERS THEN
                    NULL; -- kept, the next run copies into it again
                END;
            END IF;
            RAISE_APPLICATION_ERROR(-20002, 'TK-248 dung truoc khi xoa cot DISCUSSION cu, du lieu chua mat, hay chay lai file nay: ' || V_ERR);
        END IF;
        V_TYPE := NULL;
        V_COPY := 1;
    END IF;

    -- The old column is gone (dropped just above, or by a run cut off before the rename): the copy takes its name
    IF V_TYPE IS NULL THEN
        BEGIN
            SELECT COUNT(1) INTO V_MIRROR FROM USER_TRIGGERS WHERE TRIGGER_NAME = 'HIS_DEBATE_TK248';
            IF V_MIRROR > 0 THEN
                EXECUTE IMMEDIATE 'DROP TRIGGER HIS_DEBATE_TK248';
            END IF;
            IF V_COPY > 0 THEN
                EXECUTE IMMEDIATE 'ALTER TABLE HIS_DEBATE RENAME COLUMN DISCUSSION_CLOB TO DISCUSSION';
            ELSE
                EXECUTE IMMEDIATE 'ALTER TABLE HIS_DEBATE ADD (DISCUSSION CLOB)';
                EXECUTE IMMEDIATE 'COMMENT ON COLUMN HIS_DEBATE.DISCUSSION IS ''Y kien thao luan''';
            END IF;
        EXCEPTION WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20003, 'TK-248 chua dat xong cot DISCUSSION moi (du lieu dang o DISCUSSION_CLOB),'
                || ' MOS chua ghi duoc phieu, hay chay lai file nay ngay: ' || SUBSTR(SQLERRM, 1, 1000));
        END;
    END IF;
    EXECUTE IMMEDIATE 'ALTER SESSION SET DDL_LOCK_TIMEOUT = 0';
EXCEPTION WHEN OTHERS THEN
    EXECUTE IMMEDIATE 'ALTER SESSION SET DDL_LOCK_TIMEOUT = 0';
    RAISE;
END;
/
