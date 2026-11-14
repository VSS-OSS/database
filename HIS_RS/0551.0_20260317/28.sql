CREATE OR REPLACE TRIGGER HIS_RS.HIS_SERVICE_REQ_7
BEFORE UPDATE OF EXECUTE_ROOM_ID, INTRUCTION_TIME, PRIORITY
ON HIS_SERVICE_REQ
FOR EACH ROW
DECLARE
    V_TYPE        NUMBER := 2;
    V_COUNT       NUMBER;
    V_DAY         NUMBER(14);
    V_DAY_OLD     NUMBER(14);
    V_BASE        VARCHAR2(100);
    V_PRIORITY    NUMBER := NVL(:NEW.PRIORITY,0);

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

    --------------------------------------------------
    -- Xác định ngày cũ
    --------------------------------------------------
    V_DAY_OLD := :OLD.INTRUCTION_TIME 
                 - MOD(:OLD.INTRUCTION_TIME,1000000);

    --------------------------------------------------
    -- Xác định ngày mới
    --------------------------------------------------
    IF LENGTH(:NEW.INTRUCTION_TIME) = 14 THEN
        V_DAY := :NEW.INTRUCTION_TIME 
                 - MOD(:NEW.INTRUCTION_TIME,1000000);
    ELSE
        V_DAY := TO_NUMBER(TO_CHAR(SYSDATE,'YYYYMMDD')||'000000');
        :NEW.INTRUCTION_TIME := V_DAY;
    END IF;

    --------------------------------------------------
    -- Kiểm tra có cần cấp lại số không
    --------------------------------------------------
    IF (
          :OLD.EXECUTE_ROOM_ID <> :NEW.EXECUTE_ROOM_ID
       OR V_DAY_OLD <> V_DAY
       --OR NVL(:OLD.PRIORITY,0) <> V_PRIORITY
       )
       AND :NEW.NUM_ORDER_ISSUE_ID IS NULL
    THEN

        -- Reset call info nếu đổi phòng
        IF :OLD.EXECUTE_ROOM_ID <> :NEW.EXECUTE_ROOM_ID THEN
            :NEW.CALL_COUNT := NULL;
            :NEW.CALL_TIME  := NULL;
        END IF;

        --------------------------------------------------
        -- Xác định BASE mới
        --------------------------------------------------
        --V_BASE := TO_CHAR(:NEW.EXECUTE_ROOM_ID) || '_' || TO_CHAR(V_DAY) || '_' || TO_CHAR(V_PRIORITY);
		V_BASE := TO_CHAR(:NEW.EXECUTE_ROOM_ID) || '_' || TO_CHAR(V_DAY);
        --------------------------------------------------
        -- Atomic tăng COUNT
        --------------------------------------------------
        UPDATE HIS_ORDINAL
           SET COUNT = COUNT + 1
         WHERE TYPE = V_TYPE
           AND BASE = V_BASE
        RETURNING COUNT INTO V_COUNT;

        IF SQL%ROWCOUNT = 0 THEN
            V_COUNT := 1;

            INSERT INTO HIS_ORDINAL(TYPE,BASE,COUNT,DESCRIPTION)
            VALUES (V_TYPE,
                    V_BASE,
                    V_COUNT,
                    'SO THU TU YEU CAU DICH VU');
        END IF;

        --------------------------------------------------
        -- Skip reserved nếu có
        --------------------------------------------------
        V_COUNT := NEXT_VALID_NUMBER(
                        V_COUNT,
                        :NEW.RESERVED_NUM_ORDER);

        -- Update lại đúng giá trị cuối
        UPDATE HIS_ORDINAL
           SET COUNT = V_COUNT
         WHERE TYPE = V_TYPE
           AND BASE = V_BASE;

        :NEW.NUM_ORDER := V_COUNT;

        --------------------------------------------------
        -- Tính thời gian dự kiến
        --------------------------------------------------
        PKG_CREATE_ESTIMATE_TIME.PRO_CREATE_ESTIMATE_TIME(
            :NEW.EXECUTE_ROOM_ID,
            :NEW.NUM_ORDER,
            :NEW.INTRUCTION_TIME,
            :NEW.ESTIMATE_TIME_FROM,
            :NEW.ESTIMATE_TIME_TO
        );

    END IF;

END;
/