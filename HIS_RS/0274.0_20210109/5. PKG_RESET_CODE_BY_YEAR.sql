CREATE OR REPLACE PACKAGE PKG_RESET_CODE_BY_YEAR IS

  /*
  Reset ma benh nhan va ma dieu tri theo nam
  */
  PROCEDURE PRO_RESET_CODE_BY_YEAR;

END PKG_RESET_CODE_BY_YEAR;
/
CREATE OR REPLACE PACKAGE BODY PKG_RESET_CODE_BY_YEAR IS

  PROCEDURE PRO_RESET_CODE_BY_YEAR AS
    V_YEAR                  VARCHAR(2);
    V_PATIENT_CODE_OPTION   NUMBER(2) := 0;
    V_TREATMENT_CODE_OPTION NUMBER(2) := 0;
    V_EXP_MEST_CODE_OPTION  NUMBER(2) := 0;
    V_IMP_MEST_CODE_OPTION  NUMBER(2) := 0;
    V_CHECK                 NUMBER(10);
    V_PATIENT_CODE_CFG      VARCHAR(50) := 'HIS.HIS_PATIENT.PATIENT_CODE_OPTION';
    V_TREATMENT_CODE_CFG    VARCHAR(50) := 'HIS.HIS_TREATMENT.TREATMENT_CODE_OPTION';
    V_EXP_MEST_CODE_CFG     VARCHAR(50) := 'HIS.HIS_EXP_MEST.EXP_MEST_CODE_OPTION';
    V_IMP_MEST_CODE_CFG     VARCHAR(50) := 'HIS.HIS_IMP_MEST.EXP_MEST_CODE_OPTION';
    V_CUR_PATIENT_CODE      NUMBER;
    V_CUR_TREATMENT_CODE    NUMBER;
    V_CUR_EXP_MEST_CODE     NUMBER;
    V_CUR_IMP_MEST_CODE     NUMBER;
    V_UP_TO                 NUMBER;
    V_CURR_SEQ              NUMBER;
  BEGIN
    SELECT TO_CHAR(SYSDATE, 'YY') INTO V_YEAR FROM DUAL;
  
    SELECT COUNT(1) INTO V_CHECK FROM HIS_CONFIG WHERE KEY = V_PATIENT_CODE_CFG;
    IF V_CHECK > 0 THEN
      SELECT TO_NUMBER(NVL(NVL(VALUE, DEFAULT_VALUE), '0'))
        INTO V_PATIENT_CODE_OPTION
        FROM HIS_CONFIG
       WHERE KEY = V_PATIENT_CODE_CFG;
    ELSE
      V_PATIENT_CODE_OPTION := 0;
    END IF;
  
    SELECT COUNT(1) INTO V_CHECK FROM HIS_CONFIG WHERE KEY = V_TREATMENT_CODE_CFG;
    IF V_CHECK > 0 THEN
      SELECT TO_NUMBER(NVL(NVL(VALUE, DEFAULT_VALUE), '0'))
        INTO V_TREATMENT_CODE_OPTION
        FROM HIS_CONFIG
       WHERE KEY = V_TREATMENT_CODE_CFG;
    ELSE
      V_TREATMENT_CODE_OPTION := 0;
    END IF;
  
    SELECT COUNT(1) INTO V_CHECK FROM HIS_CONFIG WHERE KEY = V_EXP_MEST_CODE_CFG;
    IF V_CHECK > 0 THEN
      SELECT TO_NUMBER(NVL(NVL(VALUE, DEFAULT_VALUE), '0'))
        INTO V_EXP_MEST_CODE_OPTION
        FROM HIS_CONFIG
       WHERE KEY = V_EXP_MEST_CODE_CFG;
    ELSE
      V_EXP_MEST_CODE_OPTION := 0;
    END IF;
  
    SELECT COUNT(1) INTO V_CHECK FROM HIS_CONFIG WHERE KEY = V_IMP_MEST_CODE_CFG;
    IF V_CHECK > 0 THEN
      SELECT TO_NUMBER(NVL(NVL(VALUE, DEFAULT_VALUE), '0'))
        INTO V_IMP_MEST_CODE_OPTION
        FROM HIS_CONFIG
       WHERE KEY = V_IMP_MEST_CODE_CFG;
    ELSE
      V_IMP_MEST_CODE_OPTION := 0;
    END IF;
  
    ---Neu co cau hinh sinh patient_code theo nam (dinh dang: 00YYTTTTTT: trong do YY: la nam ; TTTTTT: la so tu tang)
    IF V_PATIENT_CODE_OPTION = 1 THEN
      SELECT COUNT(1) INTO V_CHECK FROM HIS_PATIENT;
    
      IF V_CHECK = 0 THEN
        V_CUR_PATIENT_CODE := 0;
      ELSE
        SELECT MAX(TO_NUMBER(PATIENT_CODE)) INTO V_CUR_PATIENT_CODE FROM HIS_PATIENT;
      END IF;
    
      V_UP_TO := TO_NUMBER(V_YEAR || '000000');
    
      --Neu ma hien tai nho hon so can tang thi tang sequence len
      IF V_CUR_PATIENT_CODE < V_UP_TO THEN
        LOOP
          SELECT HIS_PATIENT_SEQ_3.NEXTVAL INTO V_CURR_SEQ FROM DUAL;
          IF V_CURR_SEQ >= V_UP_TO THEN
            EXIT;
          END IF;
        END LOOP;
      END IF;
    END IF;
  
    ---Neu co cau hinh sinh treatment_code theo nam (dinh dang: 0000YYTTTTTT: trong do YY: la nam ; TTTTTT: la so tu tang)
    IF V_TREATMENT_CODE_OPTION = 1 THEN
      SELECT COUNT(1) INTO V_CHECK FROM HIS_TREATMENT;
    
      IF V_CHECK = 0 THEN
        V_CUR_TREATMENT_CODE := 0;
      ELSE
        SELECT MAX(TO_NUMBER(TREATMENT_CODE)) INTO V_CUR_TREATMENT_CODE FROM HIS_TREATMENT;
      END IF;
    
      V_UP_TO := TO_NUMBER(V_YEAR || '000000');
    
      --Neu ma hien tai nho hon so can tang thi tang sequence len
      IF V_CUR_TREATMENT_CODE < V_UP_TO THEN
        LOOP
          SELECT HIS_TREATMENT_SEQ_3.NEXTVAL INTO V_CURR_SEQ FROM DUAL;
          IF V_CURR_SEQ >= V_UP_TO THEN
            EXIT;
          END IF;
        END LOOP;
      END IF;
    END IF;
  
    ---Neu co cau hinh sinh exp_mest_code theo nam (dinh dang: 0000YYTTTTTT: trong do YY: la nam ; TTTTTT: la so tu tang)
    IF V_EXP_MEST_CODE_OPTION = 1 THEN
      SELECT COUNT(1) INTO V_CHECK FROM HIS_EXP_MEST;
    
      IF V_CHECK = 0 THEN
        V_CUR_EXP_MEST_CODE := 0;
      ELSE
        SELECT MAX(TO_NUMBER(EXP_MEST_CODE)) INTO V_CUR_EXP_MEST_CODE FROM HIS_EXP_MEST;
      END IF;
    
      V_UP_TO := TO_NUMBER(V_YEAR || '000000');
    
      --Neu ma hien tai nho hon so can tang thi tang sequence len
      IF V_CUR_EXP_MEST_CODE < V_UP_TO THEN
        LOOP
          SELECT HIS_EXP_MEST_SEQ_3.NEXTVAL INTO V_CURR_SEQ FROM DUAL;
          IF V_CURR_SEQ >= V_UP_TO THEN
            EXIT;
          END IF;
        END LOOP;
      END IF;
    END IF;
  
    ---Neu co cau hinh sinh imp_mest_code theo nam (dinh dang: 0000YYTTTTTT: trong do YY: la nam ; TTTTTT: la so tu tang)
    IF V_IMP_MEST_CODE_OPTION = 1 THEN
      SELECT COUNT(1) INTO V_CHECK FROM HIS_IMP_MEST;
    
      IF V_CHECK = 0 THEN
        V_CUR_IMP_MEST_CODE := 0;
      ELSE
        SELECT MAX(TO_NUMBER(IMP_MEST_CODE)) INTO V_CUR_IMP_MEST_CODE FROM HIS_IMP_MEST;
      END IF;
    
      V_UP_TO := TO_NUMBER(V_YEAR || '000000');
    
      --Neu ma hien tai nho hon so can tang thi tang sequence len
      IF V_CUR_IMP_MEST_CODE < V_UP_TO THEN
        LOOP
          SELECT HIS_IMP_MEST_SEQ_3.NEXTVAL INTO V_CURR_SEQ FROM DUAL;
          IF V_CURR_SEQ >= V_UP_TO THEN
            EXIT;
          END IF;
        END LOOP;
      END IF;
    END IF;
  
  EXCEPTION
    WHEN OTHERS THEN
      PRO_INSERT_DB_LOG('PKG_RESET_CODE_BY_YEAR', SQLCODE || '.' || SQLERRM, 'PKG_RESET_CODE_BY_YEAR');
      COMMIT;
  END PRO_RESET_CODE_BY_YEAR;
END;
/
