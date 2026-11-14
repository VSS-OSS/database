CREATE OR REPLACE TRIGGER "HIS_RS"."HIS_SERVICE_REQ_4" BEFORE
    INSERT ON HIS_SERVICE_REQ
    FOR EACH ROW
DECLARE
    V_TYPE                  NUMBER := 2;
    V_COUNT                 HIS_ORDINAL.COUNT%TYPE;
    V_DAY                   NUMBER(14);
    V_PATTERN               VARCHAR2(20);
    V_CHECK                 NUMBER(14);
    V_ROOM                  HIS_ROOM%ROWTYPE;
    V_CHECK_IS_HOLD_ORDER   NUMBER(19);
    V_HOLD_ORDER            NUMBER(19);
BEGIN
    IF :NEW.NUM_ORDER IS NOT NULL THEN
        PKG_CREATE_ESTIMATE_TIME.PRO_CREATE_ESTIMATE_TIME(:NEW.EXECUTE_ROOM_ID, :NEW.NUM_ORDER, :NEW.INTRUCTION_TIME, :NEW.ESTIMATE_TIME_FROM
        , :NEW.ESTIMATE_TIME_TO);

        RETURN;
    END IF; --NEU TRUYEN VAO STT THI KO XU LY GI NUA

    IF :NEW.NUM_ORDER_BASE IS NOT NULL THEN --NEU BACKEND TRUYEN VAO BASE THI SU DUNG LUON GIA TRI NAY DE DAY VAO ORDINAL SINH STT
        UPDATE HIS_ORDINAL
        SET
            COUNT = COUNT + 1
        WHERE
            TYPE = V_TYPE
            AND BASE = :NEW.NUM_ORDER_BASE
        RETURNING COUNT INTO V_COUNT;

        IF SQL%ROWCOUNT = 0 THEN
            V_COUNT := 1; --TAM THOI FIX = 1 --> CHO NAY CAN XU LY THEM (TIENCB CHUA XU LY): BACKEND TRUYEN VAO STT BAT DAU TRONG TRUONG HOP TAO MOI DL TRONG ORDINAL
            INSERT INTO HIS_ORDINAL (
                "TYPE",
                "BASE",
                "COUNT",
                "DESCRIPTION"
            ) VALUES (
                V_TYPE,
                :NEW.NUM_ORDER_BASE,
                V_COUNT,
                'SO THU TU YEU CAU DICH VU'
            );

        END IF;

        :NEW.NUM_ORDER := V_COUNT;
        PKG_CREATE_ESTIMATE_TIME.PRO_CREATE_ESTIMATE_TIME(:NEW.EXECUTE_ROOM_ID, :NEW.NUM_ORDER, :NEW.INTRUCTION_TIME, :NEW.ESTIMATE_TIME_FROM
        , :NEW.ESTIMATE_TIME_TO);

        RETURN;
    END IF;

    IF ( LENGTH(:NEW.INTRUCTION_TIME) = 14 ) THEN
        SELECT
            ( :NEW.INTRUCTION_TIME - MOD(:NEW.INTRUCTION_TIME, 1000000) )
        INTO V_DAY
        FROM
            DUAL;

    ELSE
        SELECT
            TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDD')
                      || '000000')
        INTO V_DAY
        FROM
            DUAL;

        :NEW.INTRUCTION_TIME := V_DAY;
    END IF;

    SELECT
        *
    INTO V_ROOM
    FROM
        HIS_ROOM
    WHERE
        ID = :NEW.EXECUTE_ROOM_ID;

    IF V_ROOM.ORDER_ISSUE_CODE IS NOT NULL THEN
        --NEU ROOM CO ORDER_ISSUE_CODE TUC LA TRUONG HOP NHIEU PHONG SU DUNG CHUNG 1 DAY SO
        --KHONG THE THUC HIEN NGHIEP VU CAP DAY SO UU TIEN DUOC VOI TRUONG HOP NAY
        V_PATTERN := 'O_' || V_ROOM.ORDER_ISSUE_CODE; --THEM _ DE DAM BAO KHONG TRUNG VOI ROOM.ID
        GOTO X;
    ELSE
        --KHONG CO ORDER_ISSUE_CODE: THUC HIEN KIEM TRA NGHIEP VU PHONG CO DAY STT GIU TRUOC HAY KHONG
        IF V_ROOM.HOLD_ORDER IS NOT NULL THEN
            SELECT
                COUNT(1)
            INTO V_CHECK_IS_HOLD_ORDER
            FROM
                HIS_EXRO_ROOM      A
                JOIN HIS_EXECUTE_ROOM   B ON A.EXECUTE_ROOM_ID = B.ID
            WHERE
                B.ROOM_ID = :NEW.EXECUTE_ROOM_ID
                AND A.ROOM_ID = :NEW.REQUEST_ROOM_ID
                AND A.IS_HOLD_ORDER = 1;

            IF V_CHECK_IS_HOLD_ORDER > 0 THEN --PHONG CO GIU CHO VA PHONG CHI DINH DUOC LAY
                V_PATTERN := 'H_' || TO_CHAR(:NEW.EXECUTE_ROOM_ID);
                UPDATE HIS_ORDINAL
                SET
                    COUNT = COUNT + 1
                WHERE
                    TYPE = V_TYPE
                    AND BASE = ( V_PATTERN
                                 || '_'
                                 || TO_CHAR(V_DAY) )
                RETURNING COUNT INTO V_COUNT;

                IF SQL%ROWCOUNT > 0 THEN --UPDATE DUOC (CO DU LIEU)
                    --KIEM TRA NEU STT LA SO DUOC DE DANH, THI NHAY QUA SO TIEP THEO
                    IF :NEW.RESERVED_NUM_ORDER IS NOT NULL THEN
                        PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '1', :NEW.RESERVED_NUM_ORDER);
                        WHILE INSTR(','
                                    || :NEW.RESERVED_NUM_ORDER
                                    || ',', ','
                                            || V_COUNT
                                            || ',', 1, 1) > 0 LOOP
                            --KHONG CAN KIEM TRA CURSOR VI DA KIEM TRA TRUOC DO
                            UPDATE HIS_ORDINAL
                            SET
                                COUNT = COUNT + 1
                            WHERE
                                TYPE = V_TYPE
                                AND BASE = ( V_PATTERN
                                             || '_'
                                             || TO_CHAR(V_DAY) )
                            RETURNING COUNT INTO V_COUNT;

                            PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '1.1', V_COUNT);
                        END LOOP;

                    END IF;

                    IF V_COUNT > V_ROOM.HOLD_ORDER THEN
                        --KIEM TRA DAY SO DUOC GIU DA HET
                        --CHINH LAI PATTERN THEO DANG CHAY THEO DAY STT THONG THUONG
                        V_PATTERN := TO_CHAR(:NEW.EXECUTE_ROOM_ID);
                        GOTO X; --NHAY DEN X DE LAY STT THONG THUONG
                    ELSE
                        GOTO Y; --XONG - LAY DUOC STT DA GIU TRUOC
                    END IF;

                ELSE --KHONG UPDATE DUOC (CHUA CO DU LIEU)
                    V_COUNT := 1;
                    --KIEM TRA NEU STT LA SO DUOC DE DANH, THI NHAY QUA SO TIEP THEO
                    IF :NEW.RESERVED_NUM_ORDER IS NOT NULL THEN
                        PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '2', :NEW.RESERVED_NUM_ORDER);
                        WHILE INSTR(','
                                    || :NEW.RESERVED_NUM_ORDER
                                    || ',', ','
                                            || V_COUNT
                                            || ',', 1, 1) > 0 LOOP
                            V_COUNT := V_COUNT + 1;
                            PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '2.1', V_COUNT);
                        END LOOP;

                    END IF;

                    INSERT INTO HIS_ORDINAL (
                        "TYPE",
                        "BASE",
                        "COUNT",
                        "DESCRIPTION"
                    ) VALUES (
                        V_TYPE,
                        ( V_PATTERN
                          || '_'
                          || TO_CHAR(V_DAY) ),
                        V_COUNT,
                        'SO THU TU YEU CAU DICH VU'
                    );

                    GOTO Y;
                END IF;

            ELSE --PHONG CO GIU CHO NHUNG PHONG CHI DINH KHONG DUOC LAY
                V_PATTERN := TO_CHAR(:NEW.EXECUTE_ROOM_ID);
                V_HOLD_ORDER := V_ROOM.HOLD_ORDER + 1; --CHI DUY NHAT CHO NAY SET GIA TRI VAO V_HOLD_ORDER
                GOTO X;
            END IF;

        ELSE
            V_PATTERN := TO_CHAR(:NEW.EXECUTE_ROOM_ID);
            GOTO X;
        END IF;
    END IF;

    << X >> UPDATE HIS_ORDINAL
    SET
        COUNT = COUNT + 1
    WHERE
        TYPE = V_TYPE
        AND BASE = ( V_PATTERN
                     || '_'
                     || TO_CHAR(V_DAY) )
    RETURNING COUNT INTO V_COUNT;

    IF SQL%ROWCOUNT > 0 THEN --UPDATE DUOC (CO DU LIEU)
        --KIEM TRA NEU STT LA SO DUOC DE DANH, THI NHAY QUA SO TIEP THEO
        IF :NEW.RESERVED_NUM_ORDER IS NOT NULL THEN
            PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '3', :NEW.RESERVED_NUM_ORDER);
            WHILE INSTR(','
                        || :NEW.RESERVED_NUM_ORDER
                        || ',', ','
                                || V_COUNT
                                || ',', 1, 1) > 0 LOOP
                --KHONG CAN KIEM TRA CURSOR VI DA KIEM TRA TRUOC DO
                UPDATE HIS_ORDINAL
                SET
                    COUNT = COUNT + 1
                WHERE
                    TYPE = V_TYPE
                    AND BASE = ( V_PATTERN
                                 || '_'
                                 || TO_CHAR(V_DAY) )
                RETURNING COUNT INTO V_COUNT;

                PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '3.1', V_COUNT);
            END LOOP;

        END IF;
    ELSE --KHONG UPDATE DUOC (CHUA CO DU LIEU)
        IF V_HOLD_ORDER IS NOT NULL THEN
            V_COUNT := V_HOLD_ORDER;
        ELSE
            V_COUNT := 1;
        END IF;

        --KIEM TRA NEU STT LA SO DUOC DE DANH, THI NHAY QUA SO TIEP THEO

        IF :NEW.RESERVED_NUM_ORDER IS NOT NULL THEN
            PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '4', :NEW.RESERVED_NUM_ORDER);
            WHILE INSTR(','
                        || :NEW.RESERVED_NUM_ORDER
                        || ',', ','
                                || V_COUNT
                                || ',', 1, 1) > 0 LOOP
                V_COUNT := V_COUNT + 1;
                PRO_INSERT_DB_LOG('HIS_SERVICE_REQ_4', '4.1', V_COUNT);
            END LOOP;

        END IF;

        INSERT INTO HIS_ORDINAL (
            "TYPE",
            "BASE",
            "COUNT",
            "DESCRIPTION"
        ) VALUES (
            V_TYPE,
            ( V_PATTERN
              || '_'
              || TO_CHAR(V_DAY) ),
            V_COUNT,
            'SO THU TU YEU CAU DICH VU'
        );

    END IF;

    << Y >> :NEW.NUM_ORDER := V_COUNT;
    PKG_CREATE_ESTIMATE_TIME.PRO_CREATE_ESTIMATE_TIME(:NEW.EXECUTE_ROOM_ID, :NEW.NUM_ORDER, :NEW.INTRUCTION_TIME, :NEW.ESTIMATE_TIME_FROM
    , :NEW.ESTIMATE_TIME_TO);

EXCEPTION
    WHEN OTHERS THEN
        NULL;
END;