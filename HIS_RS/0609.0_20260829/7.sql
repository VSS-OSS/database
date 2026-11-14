CREATE OR REPLACE TRIGGER "HIS_RS"."HIS_BABY_4"
BEFORE INSERT OR UPDATE ON HIS_BABY FOR EACH ROW
DECLARE
    V_TYPE    NUMBER := 14;
    V_COUNT   HIS_ORDINAL.COUNT%TYPE;
    V_BASE    VARCHAR2(25);
    V_OLD_NUM NUMBER;
    V_HIS_BIRTH_CERT_BOOK HIS_BIRTH_CERT_BOOK%ROWTYPE;

    -- Tra so chung sinh cua ban ghi goc.
    -- Dung AUTONOMOUS_TRANSACTION de doc HIS_BABY tu trong chinh trigger cua no
    -- ma khong bi ORA-04091 (mutating table).
    FUNCTION GET_LAST_BIRTH_CERT_NUM(
        P_TREATMENT_ID NUMBER,
        P_BABY_ORDER   NUMBER,
        P_EXCLUDE_ID   NUMBER
    ) RETURN NUMBER
    IS
        PRAGMA AUTONOMOUS_TRANSACTION;
        V_NUM NUMBER;
    BEGIN
        SELECT BIRTH_CERT_NUM INTO V_NUM FROM (
            SELECT BIRTH_CERT_NUM
            FROM HIS_BABY
            WHERE TREATMENT_ID = P_TREATMENT_ID
              AND NVL(BABY_ORDER, -1) = NVL(P_BABY_ORDER, -1)
              AND BIRTH_CERT_NUM IS NOT NULL
              AND NVL(IS_DELETE, 0) = 0
              AND (P_EXCLUDE_ID IS NULL OR ID <> P_EXCLUDE_ID)
            ORDER BY ID DESC
        ) WHERE ROWNUM = 1;
        COMMIT;
        RETURN V_NUM;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            COMMIT;
            RETURN NULL;
    END GET_LAST_BIRTH_CERT_NUM;

BEGIN
    -- ============ CAP LAI: giu nguyen so chung sinh, khong cap so moi ============
    IF NVL(:NEW.IS_REISSUED, 0) = 1 THEN
        -- a) Ung dung co gui so xuong
        IF :NEW.BIRTH_CERT_NUM IS NOT NULL THEN
            RETURN;
        END IF;

        -- b) UPDATE tren chinh ban ghi da co so
        IF UPDATING AND :OLD.BIRTH_CERT_NUM IS NOT NULL THEN
            :NEW.BIRTH_CERT_NUM := :OLD.BIRTH_CERT_NUM;
            RETURN;
        END IF;

        -- c) INSERT ban ghi cap lai: lay lai so cua ban ghi goc
        --    (cung ho so dieu tri + cung thu tu sinh)
        V_OLD_NUM := GET_LAST_BIRTH_CERT_NUM(:NEW.TREATMENT_ID, :NEW.BABY_ORDER, :NEW.ID);
        IF V_OLD_NUM IS NOT NULL THEN
            :NEW.BIRTH_CERT_NUM := V_OLD_NUM;
            RETURN;
        END IF;

        -- d) Khong tim thay so cu -> chay tiep xuong duoi de cap so moi
    END IF;

    -- ============ CAP SO MOI TU SO CHUNG SINH ============
    IF :NEW.BIRTH_CERT_BOOK_ID IS NULL THEN
        RETURN;
    END IF;

    IF INSERTING
       OR (UPDATING AND (:OLD.BIRTH_CERT_BOOK_ID IS NULL
                         OR :NEW.BIRTH_CERT_BOOK_ID <> :OLD.BIRTH_CERT_BOOK_ID))
    THEN
        BEGIN
            SELECT * INTO V_HIS_BIRTH_CERT_BOOK
            FROM HIS_BIRTH_CERT_BOOK
            WHERE ID = :NEW.BIRTH_CERT_BOOK_ID
            FETCH FIRST ROW ONLY;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20141,
                    'Khong tim thay so chung sinh: ' || :NEW.BIRTH_CERT_BOOK_ID);
        END;

        IF NVL(V_HIS_BIRTH_CERT_BOOK.TOTAL, 0) <= 0 THEN
            RAISE_APPLICATION_ERROR(-20142, 'So chung sinh khong hop le (TOTAL <= 0)');
        END IF;

        V_BASE := TO_CHAR(V_HIS_BIRTH_CERT_BOOK.ID);

        UPDATE HIS_ORDINAL SET COUNT = COUNT + 1
        WHERE TYPE = V_TYPE AND BASE = V_BASE
        RETURNING COUNT INTO V_COUNT;

        IF SQL%ROWCOUNT = 0 THEN
            V_COUNT := V_HIS_BIRTH_CERT_BOOK.FROM_NUM_ORDER;
            INSERT INTO HIS_ORDINAL("TYPE","BASE","COUNT","DESCRIPTION")
            VALUES (V_TYPE, V_BASE, V_COUNT, 'SO CHUNG SINH');
        END IF;

        IF V_COUNT > V_HIS_BIRTH_CERT_BOOK.TOTAL + V_HIS_BIRTH_CERT_BOOK.FROM_NUM_ORDER - 1 THEN
            RAISE_APPLICATION_ERROR(-20143, 'So chung sinh da het so');
        END IF;

        :NEW.BIRTH_CERT_NUM := V_COUNT;
    END IF;
END;