CREATE OR REPLACE TRIGGER HIS_RS.HIS_SERVICE_REQ_4
BEFORE INSERT ON HIS_SERVICE_REQ
FOR EACH ROW
DECLARE
    V_TYPE        NUMBER := 2;
    V_COUNT       NUMBER;
    V_DAY         NUMBER(14);
    V_PATTERN     VARCHAR2(50);
    V_BASE        VARCHAR2(100);
    V_ROOM        HIS_ROOM%ROWTYPE;
    V_PRIORITY    NUMBER := NVL(:NEW.PRIORITY,0);
    V_HOLD_LIMIT  NUMBER;

    FUNCTION NEXT_VALID_NUMBER(
        P_START NUMBER,
        P_RESERVED VARCHAR2
    ) RETURN NUMBER IS
        V_NUM NUMBER := P_START;
    BEGIN
        IF P_RESERVED IS NULL THEN
            RETURN V_NUM;
        END IF;

        WHILE INSTR(','||P_RESERVED||',', ','||V_NUM||',') > 0 LOOP
            V_NUM := V_NUM + 1;
        END LOOP;

        RETURN V_NUM;
    END;

BEGIN

    -- Nếu backend truyền sẵn số
    IF :NEW.NUM_ORDER IS NOT NULL THEN
        PKG_CREATE_ESTIMATE_TIME.PRO_CREATE_ESTIMATE_TIME(
            :NEW.EXECUTE_ROOM_ID,
            :NEW.NUM_ORDER,
            :NEW.INTRUCTION_TIME,
            :NEW.ESTIMATE_TIME_FROM,
            :NEW.ESTIMATE_TIME_TO);
        RETURN;
    END IF;

    -- Xác định ngày
    IF LENGTH(:NEW.INTRUCTION_TIME) = 14 THEN
        V_DAY := :NEW.INTRUCTION_TIME - MOD(:NEW.INTRUCTION_TIME,1000000);
    ELSE
        V_DAY := TO_NUMBER(TO_CHAR(SYSDATE,'YYYYMMDD')||'000000');
        :NEW.INTRUCTION_TIME := V_DAY;
    END IF;

    -- Lấy room
    SELECT * INTO V_ROOM FROM HIS_ROOM WHERE ID = :NEW.EXECUTE_ROOM_ID;

    -- Không đánh số
    IF V_ROOM.ROOM_TYPE_ID <> 2 
       AND :NEW.SERVICE_REQ_TYPE_ID IN (6,14,15,16) THEN
        RETURN;
    END IF;

    -- Xác định pattern
    IF V_ROOM.ORDER_ISSUE_CODE IS NOT NULL THEN
        V_PATTERN := 'O_'||V_ROOM.ORDER_ISSUE_CODE;
    ELSE
        V_PATTERN := TO_CHAR(:NEW.EXECUTE_ROOM_ID);
    END IF;

    -- *** Tách dãy theo ưu tiên nếu phòng có thiết lập ***
    IF NVL(V_ROOM.IS_SPLIT_BY_PRIORITY, 0) = 1 THEN
        V_BASE := V_PATTERN || '_' || V_DAY || '_' || V_PRIORITY;
    ELSE
        V_BASE := V_PATTERN || '_' || V_DAY;
    END IF;

    ---------------------------------------------------
    -- ATOMIC UPDATE
    ---------------------------------------------------
    UPDATE HIS_ORDINAL
       SET COUNT = COUNT + 1
     WHERE TYPE = V_TYPE
       AND BASE = V_BASE
    RETURNING COUNT INTO V_COUNT;

    IF SQL%ROWCOUNT = 0 THEN
        V_COUNT := 1;
        INSERT INTO HIS_ORDINAL(TYPE,BASE,COUNT,DESCRIPTION)
        VALUES (V_TYPE,V_BASE,V_COUNT,'SO THU TU YEU CAU DICH VU');
    END IF;

    ---------------------------------------------------
    -- Skip reserved numbers
    ---------------------------------------------------
    V_COUNT := NEXT_VALID_NUMBER(V_COUNT, :NEW.RESERVED_NUM_ORDER);

    UPDATE HIS_ORDINAL
       SET COUNT = V_COUNT
     WHERE TYPE = V_TYPE
       AND BASE = V_BASE;

    :NEW.NUM_ORDER := V_COUNT;

    PKG_CREATE_ESTIMATE_TIME.PRO_CREATE_ESTIMATE_TIME(
        :NEW.EXECUTE_ROOM_ID,
        :NEW.NUM_ORDER,
        :NEW.INTRUCTION_TIME,
        :NEW.ESTIMATE_TIME_FROM,
        :NEW.ESTIMATE_TIME_TO);
END;
