CREATE OR REPLACE PACKAGE PKG_CREATE_ESTIMATE_TIME IS

  /*
  VERSION: 1
  MODIFIER: NINHDD
  MODIFY_TIME: 13/12/2018
  DESCRIPTION: TAO MOI
  */
  PROCEDURE PRO_CREATE_ESTIMATE_TIME(P_EXECUTE_ROOM_ID    HIS_SERVICE_REQ.EXECUTE_ROOM_ID%TYPE,
                                     P_NUM_ORDER          HIS_SERVICE_REQ.NUM_ORDER%TYPE,
                                     P_INTRUCTION_TIME    HIS_SERVICE_REQ.INTRUCTION_TIME%TYPE,
                                     P_ESTIMATE_TIME_FROM OUT HIS_SERVICE_REQ.ESTIMATE_TIME_FROM%TYPE,
                                     P_ESTIMATE_TIME_TO   OUT HIS_SERVICE_REQ.ESTIMATE_TIME_TO%TYPE);

END PKG_CREATE_ESTIMATE_TIME;
/
CREATE OR REPLACE PACKAGE BODY PKG_CREATE_ESTIMATE_TIME IS

  PROCEDURE PRO_CREATE_ESTIMATE_TIME(P_EXECUTE_ROOM_ID    HIS_SERVICE_REQ.EXECUTE_ROOM_ID%TYPE,
                                     P_NUM_ORDER          HIS_SERVICE_REQ.NUM_ORDER%TYPE,
                                     P_INTRUCTION_TIME    HIS_SERVICE_REQ.INTRUCTION_TIME%TYPE,
                                     P_ESTIMATE_TIME_FROM OUT HIS_SERVICE_REQ.ESTIMATE_TIME_FROM%TYPE,
                                     P_ESTIMATE_TIME_TO   OUT HIS_SERVICE_REQ.ESTIMATE_TIME_TO%TYPE) AS
    V_DAY                  NUMBER(2);
    V_HIS_EXECUTE_ROOM     HIS_EXECUTE_ROOM%ROWTYPE;
    V_HIS_ROOM_TIME        HIS_ROOM_TIME%ROWTYPE;
    V_FROM_TIME            HIS_ROOM_TIME.FROM_TIME%TYPE;
    V_TO_TIME              HIS_ROOM_TIME.TO_TIME%TYPE;
    V_SQL                  VARCHAR(1000);
    V_SQL_FROM             VARCHAR(1000);
    V_SQL_TO               VARCHAR(1000);
    V_MAX_ESTIMATE_TIME_TO HIS_SERVICE_REQ.ESTIMATE_TIME_TO%TYPE;
    V_TIME_CONVERT         VARCHAR(6) := '000000';
  BEGIN
    IF P_EXECUTE_ROOM_ID > 0 AND P_NUM_ORDER > 0 THEN
      SELECT *
        INTO V_HIS_EXECUTE_ROOM
        FROM HIS_EXECUTE_ROOM
       WHERE ROOM_ID = P_EXECUTE_ROOM_ID;
    
      IF V_HIS_EXECUTE_ROOM.AVERAGE_ETA > 0 THEN
        SELECT TO_NUMBER(TO_CHAR(TO_DATE(P_INTRUCTION_TIME,
                                         'YYYYMMDDHH24MISS'),
                                 'D'))
          INTO V_DAY
          FROM DUAL;
      
        SELECT *
          INTO V_HIS_ROOM_TIME
          FROM HIS_ROOM_TIME
         WHERE ROOM_ID = P_EXECUTE_ROOM_ID
           AND DAY = V_DAY
           AND IS_ACTIVE = 1
         ORDER BY ID FETCH FIRST ROW ONLY;
      
        IF V_HIS_ROOM_TIME.FROM_TIME IS NOT NULL THEN
          --thoi gian bat dau = (so thu tu - 1) * khoang thoi gian xu ly(phut) + thoi gian bat dau lam viec
          V_SQL := 'SELECT TO_CHAR(TO_DATE(''TIME'', ''HH24MISS'') + INTERVAL ''TOTAL_MINUTE'' MINUTE, ''HH24MISS'') FROM DUAL';
        
          V_SQL_FROM := REPLACE(V_SQL, 'TIME', V_HIS_ROOM_TIME.FROM_TIME);
          V_SQL_FROM := REPLACE(V_SQL_FROM,
                                'TOTAL_MINUTE',
                                V_HIS_EXECUTE_ROOM.AVERAGE_ETA *
                                (P_NUM_ORDER - 1));
          EXECUTE IMMEDIATE V_SQL_FROM
            INTO V_FROM_TIME;
        
          IF TO_NUMBER(V_FROM_TIME) < MOD(P_INTRUCTION_TIME, 1000000) THEN
            SELECT MAX(ESTIMATE_TIME_TO)
              INTO V_MAX_ESTIMATE_TIME_TO
              FROM HIS_SERVICE_REQ
             WHERE EXECUTE_ROOM_ID = P_EXECUTE_ROOM_ID
               AND INTRUCTION_DATE =
                   (P_INTRUCTION_TIME - MOD(P_INTRUCTION_TIME, 1000000));
            IF V_MAX_ESTIMATE_TIME_TO IS NOT NULL THEN
              IF V_MAX_ESTIMATE_TIME_TO < P_INTRUCTION_TIME THEN
                V_FROM_TIME := TRIM(TO_CHAR(MOD(P_INTRUCTION_TIME, 1000000),
                                            V_TIME_CONVERT));
              ELSE
                V_FROM_TIME := TRIM(TO_CHAR(MOD(V_MAX_ESTIMATE_TIME_TO,
                                                1000000),
                                            V_TIME_CONVERT));
              END IF;
            ELSE
              V_FROM_TIME := TRIM(TO_CHAR(MOD(P_INTRUCTION_TIME, 1000000),
                                          V_TIME_CONVERT));
            END IF;
          END IF;
        
          V_SQL_TO := REPLACE(V_SQL, 'TIME', V_FROM_TIME);
          V_SQL_TO := REPLACE(V_SQL_TO,
                              'TOTAL_MINUTE',
                              V_HIS_EXECUTE_ROOM.AVERAGE_ETA);
          EXECUTE IMMEDIATE V_SQL_TO
            INTO V_TO_TIME;
        
          P_ESTIMATE_TIME_FROM := P_INTRUCTION_TIME -
                                  MOD(P_INTRUCTION_TIME, 1000000) +
                                  TO_NUMBER(V_FROM_TIME);
          P_ESTIMATE_TIME_TO   := P_INTRUCTION_TIME -
                                  MOD(P_INTRUCTION_TIME, 1000000) +
                                  TO_NUMBER(V_TO_TIME);
        END IF;
      END IF;
    END IF;
  
  EXCEPTION
    WHEN OTHERS THEN
      PRO_INSERT_DB_LOG('PKG_CREATE_ESTIMATE_TIME',
                        SQLCODE || '.' || SQLERRM,
                        'PRO_CREATE_ESTIMATE_TIME');
      COMMIT;
      P_ESTIMATE_TIME_FROM := NULL;
      P_ESTIMATE_TIME_TO   := NULL;
  END PRO_CREATE_ESTIMATE_TIME;
END;
/
