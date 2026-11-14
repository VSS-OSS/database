create or replace PACKAGE PKG_MEDI_RECORD_STORE_CODE IS
  PROCEDURE PRO_GET(
    P_STORE_CODE      OUT VARCHAR2,
    P_SEED_CODE_TIME  IN  DATE,
    P_SEED_CODE IN VARCHAR2, 
    P_FORMAT_OPTION IN NUMBER
  );
END PKG_MEDI_RECORD_STORE_CODE;


create or replace package body PKG_MEDI_RECORD_STORE_CODE is

  PROCEDURE PRO_GET(P_STORE_CODE OUT VARCHAR2,
                    P_SEED_CODE_TIME DATE,
                    P_SEED_CODE VARCHAR2,
                    P_FORMAT_OPTION NUMBER
                    ) IS
    V_BASE VARCHAR2(50);
    V_COUNT HIS_ORDINAL.COUNT%TYPE;
    V_YEAR VARCHAR2(2);
    F_TYPE       NUMBER := 15;
    V_PATTERN_CONVERT VARCHAR(12) := '00000';
  BEGIN
    IF P_SEED_CODE IS NULL OR P_SEED_CODE_TIME IS NULL THEN
      P_STORE_CODE := NULL;
      RETURN;
    END IF;

    V_YEAR := TO_CHAR(P_SEED_CODE_TIME,'YY');
    V_BASE := TRIM(P_SEED_CODE) || '-' || V_YEAR;

    UPDATE HIS_ORDINAL
       SET COUNT = COUNT + 1
     WHERE TYPE = F_TYPE
       AND BASE = V_BASE
    RETURNING COUNT INTO V_COUNT;

    IF SQL%ROWCOUNT = 0 THEN
      V_COUNT := 1;
      INSERT INTO HIS_ORDINAL
        ("TYPE", "BASE", "COUNT", "DESCRIPTION")
      VALUES
        (F_TYPE, V_BASE, V_COUNT, 'SỐ LƯU TRỮ');
    END IF;

    IF P_FORMAT_OPTION = 9 THEN
        P_STORE_CODE := UPPER(TRIM(P_SEED_CODE)) || '/'
                    || TO_CHAR(V_COUNT, V_PATTERN_CONVERT) || '/'
                    || V_YEAR;
    ELSE
        P_STORE_CODE := TO_CHAR(V_COUNT, V_PATTERN_CONVERT) || '/'
                      || TRIM(P_SEED_CODE) || '/'
                      || V_YEAR;
    END IF;
    
  EXCEPTION
    WHEN OTHERS THEN
    PRO_INSERT_DB_LOG('PKG_MEDI_RECORD_STORE_CODE',
                        'SEED_CODE=' || P_SEED_CODE || ', SEED_TIME=' || TO_CHAR(P_SEED_CODE_TIME, 'DD/MM/YYYY'),
                        'PRO_GET');
  END;
end PKG_MEDI_RECORD_STORE_CODE;