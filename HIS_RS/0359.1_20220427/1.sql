CREATE OR REPLACE PACKAGE PKG_UPDATE_BED_AMOUNT_TEMP IS

  -- VERSION: 1.0
  -- AUTHOR  : DUC NINH
  -- CREATED : 4/19/2022 4:13:05 PM
  -- PURPOSE : TAO LAI PACKAGE PKG_UPDATE_SESE_AMOUNT_TEMP CHO DUNG NGHIEP VU GIUONG.

  PROCEDURE PRO_EXECUTE;

END PKG_UPDATE_BED_AMOUNT_TEMP;
/
CREATE OR REPLACE PACKAGE BODY PKG_UPDATE_BED_AMOUNT_TEMP IS

  PROCEDURE PRO_EXECUTE AS
  
    V_VALUE HIS_CONFIG.VALUE%TYPE;
    V_KEY   HIS_CONFIG.KEY%TYPE := 'MOS.HIS_SERE_SERV.IS_USING_BED_TEMP';
  
    TYPE T_SERVICE_REQ_13 IS TABLE OF V_HIS_SERVICE_REQ_13%ROWTYPE INDEX BY BINARY_INTEGER;
    TYPE T_DEPARTMENT IS TABLE OF HIS_DEPARTMENT%ROWTYPE INDEX BY BINARY_INTEGER;
    TYPE T_SESE IS TABLE OF HIS_SERE_SERV%ROWTYPE INDEX BY BINARY_INTEGER;
  
    V_MAP_REQ_13     T_SERVICE_REQ_13;
    V_MAP_DEPARTMENT T_DEPARTMENT;
    V_REQ_13         V_HIS_SERVICE_REQ_13%ROWTYPE;
    V_DEPARTMENT     HIS_DEPARTMENT%ROWTYPE;
    V_AMOUNT_TEMP    HIS_SERE_SERV.AMOUNT_TEMP%TYPE;
    V_SERVICE_REQ_ID HIS_SERVICE_REQ.ID%TYPE;
    V_SERE_SERV      T_SESE;
  
    V_DIFF_DATE         NUMBER;
    V_DIFF_DATE_NOW     NUMBER;
    V_DIFF_MINUTES      NUMBER;
    V_INTRUCTION_TIME   NUMBER;
    D_CLINICAL_IN_TIME  DATE;
    D_START_TIME        DATE;
    D_INTRUCTION_TIME   DATE;
    D_NOW               DATE;
    D_END_DAY_INTR_TIME DATE;
  
    CURSOR C_REQ_13 IS
      SELECT SERE.*
        FROM V_HIS_SERVICE_REQ_13 SERE
       WHERE (SERE.IS_PAUSE IS NULL OR SERE.IS_PAUSE <> 1)
         AND SERE.BED_LOG_ID IS NOT NULL
         AND SERE.BED_LOG_FINISH_TIME IS NULL
         AND EXISTS (SELECT 1
                FROM HIS_SERE_SERV SESE
               WHERE SERE.ID = SESE.SERVICE_REQ_ID
                 AND SESE.AMOUNT_TEMP = 0
                 AND (IS_TEMP_BED_PROCESSED IS NULL OR IS_TEMP_BED_PROCESSED <> 1)
                 AND SESE.TDL_SERVICE_TYPE_ID = 8);
  
    CURSOR C_DEPRTMENT IS
      SELECT * FROM HIS_DEPARTMENT;
  
  BEGIN
    SELECT NVL(VALUE, NVL(DEFAULT_VALUE, '0')) INTO V_VALUE FROM HIS_CONFIG WHERE KEY = V_KEY;
  
    --NEU CO CAU HINH
    IF V_VALUE = '1' THEN
      OPEN C_REQ_13;
      LOOP
        FETCH C_REQ_13
          INTO V_REQ_13;
        EXIT WHEN C_REQ_13%NOTFOUND;
      
        V_MAP_REQ_13(V_REQ_13.ID) := V_REQ_13;
      END LOOP;
      CLOSE C_REQ_13;
    
      IF V_MAP_REQ_13.COUNT > 0 THEN
      
        OPEN C_DEPRTMENT;
        LOOP
          FETCH C_DEPRTMENT
            INTO V_DEPARTMENT;
          EXIT WHEN C_DEPRTMENT%NOTFOUND;
        
          V_MAP_DEPARTMENT(V_DEPARTMENT.ID) := V_DEPARTMENT;
        END LOOP;
        CLOSE C_DEPRTMENT;
      
        SELECT SS.* BULK COLLECT
          INTO V_SERE_SERV
          FROM HIS_SERE_SERV SS
          JOIN HIS_TREATMENT TREA ON SS.TDL_TREATMENT_ID = TREA.ID
          JOIN HIS_SERVICE_REQ SERE ON SS.SERVICE_REQ_ID = SERE.ID
          JOIN HIS_BED_LOG BELO ON SERE.BED_LOG_ID = BELO.ID
         WHERE (SS.IS_DELETE IS NULL OR SS.IS_DELETE <> 1)
           AND SS.TDL_SERVICE_TYPE_ID = 8
           AND SS.AMOUNT_TEMP = 0
           AND SERE.BED_LOG_ID IS NOT NULL
           AND BELO.FINISH_TIME IS NULL
           AND (IS_TEMP_BED_PROCESSED IS NULL OR IS_TEMP_BED_PROCESSED <> 1)
           AND (TREA.IS_PAUSE IS NULL OR TREA.IS_PAUSE <> 1)
           AND (TREA.IS_OLD_TEMP_BED IS NULL OR TREA.IS_OLD_TEMP_BED <> 1);
      
        D_NOW := SYSDATE;
      
        FOR I IN V_SERE_SERV.FIRST .. V_SERE_SERV.LAST LOOP
          IF V_MAP_REQ_13.EXISTS(V_SERE_SERV(I).SERVICE_REQ_ID) AND V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID)
            .BED_LOG_START_TIME IS NOT NULL THEN
            V_AMOUNT_TEMP      := V_SERE_SERV(I).AMOUNT_TEMP;
            D_CLINICAL_IN_TIME := TO_DATE(V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).CLINICAL_IN_TIME,
                                          'YYYYMMDDHH24MISS');
            D_START_TIME       := TO_DATE(V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).BED_LOG_START_TIME,
                                          'YYYYMMDDHH24MISS');
            D_INTRUCTION_TIME  := TO_DATE(V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).INTRUCTION_TIME,
                                          'YYYYMMDDHH24MISS');
            -- LAY THOI DIEM 0 GIO 00 NGAY TIEP THEO CUA NGAY CHI DINH
            D_END_DAY_INTR_TIME := TRUNC(D_INTRUCTION_TIME) + 1;
          
            V_DIFF_DATE     := TRUNC(D_START_TIME - D_CLINICAL_IN_TIME);
            V_DIFF_DATE_NOW := TRUNC(D_NOW - D_START_TIME);
          
            IF D_NOW < D_END_DAY_INTR_TIME Then
              V_DIFF_MINUTES := TRUNC((D_NOW - D_INTRUCTION_TIME) * 1440);
            ELSE
              --CONG 1 DE TINH DUNG 24H CHAY JOB
              V_DIFF_MINUTES := TRUNC((D_END_DAY_INTR_TIME - D_INTRUCTION_TIME) * 1440) + 60;
            END IF;
          
            IF V_DIFF_DATE = 0 AND V_DIFF_DATE_NOW = 0 THEN
              IF V_DIFF_MINUTES < 240 THEN
                V_AMOUNT_TEMP := 0;
              ELSE
                V_AMOUNT_TEMP := 0.5;
              END IF;
            ELSIF (V_DIFF_DATE = 0 AND V_DIFF_DATE_NOW > 0) OR V_DIFF_DATE > 0 THEN
              IF V_MAP_DEPARTMENT(V_SERE_SERV(I).TDL_REQUEST_DEPARTMENT_ID).IS_EMERGENCY = 1 THEN
                IF V_DIFF_MINUTES < 240 THEN
                  V_AMOUNT_TEMP := 0;
                ELSIF V_DIFF_MINUTES = 240 OR (240 < V_DIFF_MINUTES AND V_DIFF_MINUTES < 1440) THEN
                  V_AMOUNT_TEMP := 0.5;
                ELSE
                  V_AMOUNT_TEMP := 1;
                END IF;
              ELSE
                IF V_DIFF_MINUTES < 1440 THEN
                  V_AMOUNT_TEMP := 0.5;
                ELSE
                  V_AMOUNT_TEMP := 1;
                END IF;
              END IF;
            END IF;
          
            UPDATE HIS_SERE_SERV
               SET AMOUNT_TEMP = V_AMOUNT_TEMP, IS_TEMP_BED_PROCESSED = 1
             WHERE ID = V_SERE_SERV(I).ID;
          
            IF V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).BED_LOG_FINISH_TIME IS NULL THEN
              V_INTRUCTION_TIME := TO_NUMBER(TO_CHAR(TRUNC(D_NOW), 'YYYYMMDDHH24MISS'));
              --INSERT HIS_SERVICE_REQ
              INSERT INTO HIS_SERVICE_REQ
                (ASSIGNED_EXECUTE_LOGINNAME,
                 ASSIGNED_EXECUTE_USERNAME,
                 BED_LOG_ID,
                 CASHIER_ROOM_ID,
                 CONSULTANT_LOGINNAME,
                 CONSULTANT_USERNAME,
                 ESTIMATE_TIME_FROM,
                 ESTIMATE_TIME_TO,
                 EXECUTE_DEPARTMENT_ID,
                 EXECUTE_GROUP_ID,
                 EXECUTE_LOGINNAME,
                 EXECUTE_ROOM_ID,
                 EXECUTE_USERNAME,
                 EXECUTE_USER_TITLE,
                 EXECUTE_WORKING_SHIFT_ID,
                 EXE_DESK_ID,
                 EXE_SERVICE_MODULE_ID,
                 EXE_WORKING_SHIFT_ID,
                 EXP_MEST_TEMPLATE_ID,
                 ICD_CAUSE_CODE,
                 ICD_CAUSE_NAME,
                 ICD_CODE,
                 ICD_ID__DELETE,
                 ICD_NAME,
                 ICD_SUB_CODE,
                 ICD_TEXT,
                 PARENT_ID,
                 PRIORITY,
                 PRIORITY_TYPE_ID,
                 REQUEST_DEPARTMENT_ID,
                 REQUEST_LOGINNAME,
                 REQUEST_ROOM_ID,
                 REQUEST_USERNAME,
                 REQUEST_USER_TITLE,
                 REQ_WORKING_SHIFT_ID,
                 SERVICE_REQ_STT_ID,
                 SERVICE_REQ_TYPE_ID,
                 TDL_APPOINTMENT_DATE,
                 TDL_HEIN_CARD_NUMBER,
                 TDL_HEIN_MEDI_ORG_CODE,
                 TDL_HEIN_MEDI_ORG_NAME,
                 TDL_INSTRUCTION_NOTE,
                 TDL_IS_KSK_APPROVE,
                 TDL_KSK_CONTRACT_ID,
                 TDL_KSK_IS_REQUIRED_APPROVAL,
                 TDL_PATIENT_ADDRESS,
                 TDL_PATIENT_AVATAR_URL,
                 TDL_PATIENT_CAREER_NAME,
                 TDL_PATIENT_CCCD_DATE,
                 TDL_PATIENT_CCCD_NUMBER,
                 TDL_PATIENT_CCCD_PLACE,
                 TDL_PATIENT_CLASSIFY_ID,
                 TDL_PATIENT_CMND_DATE,
                 TDL_PATIENT_CMND_NUMBER,
                 TDL_PATIENT_CMND_PLACE,
                 TDL_PATIENT_CODE,
                 TDL_PATIENT_COMMUNE_CODE,
                 TDL_PATIENT_COMMUNE_NAME,
                 TDL_PATIENT_DISTRICT_CODE,
                 TDL_PATIENT_DISTRICT_NAME,
                 TDL_PATIENT_DOB,
                 TDL_PATIENT_FIRST_NAME,
                 TDL_PATIENT_GENDER_ID,
                 TDL_PATIENT_GENDER_NAME,
                 TDL_PATIENT_ID,
                 TDL_PATIENT_IS_HAS_NOT_DAY_DOB,
                 TDL_PATIENT_LAST_NAME,
                 TDL_PATIENT_MILITARY_RANK_NAME,
                 TDL_PATIENT_MOBILE,
                 TDL_PATIENT_NAME,
                 TDL_PATIENT_NATIONAL_CODE,
                 TDL_PATIENT_NATIONAL_NAME,
                 TDL_PATIENT_PASSPORT_DATE,
                 TDL_PATIENT_PASSPORT_NUMBER,
                 TDL_PATIENT_PASSPORT_PLACE,
                 TDL_PATIENT_PHONE,
                 TDL_PATIENT_POSITION_ID,
                 TDL_PATIENT_PROVINCE_CODE,
                 TDL_PATIENT_PROVINCE_NAME,
                 TDL_PATIENT_TYPE_ID,
                 TDL_PATIENT_UNSIGNED_NAME,
                 TDL_PATIENT_WORK_PLACE,
                 TDL_PATIENT_WORK_PLACE_NAME,
                 TDL_SERVICE_IDS,
                 TDL_TREATMENT_CODE,
                 TDL_TREATMENT_TYPE_ID,
                 TRACKING_ID,
                 TRADITIONAL_ICD_CODE,
                 TRADITIONAL_ICD_NAME,
                 TRADITIONAL_ICD_SUB_CODE,
                 TRADITIONAL_ICD_TEXT,
                 TREATMENT_ID,
                 TREATMENT_INSTRUCTION,
                 TREATMENT_TYPE_ID,
                 INTRUCTION_TIME)
              VALUES
                (V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ASSIGNED_EXECUTE_LOGINNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ASSIGNED_EXECUTE_USERNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).BED_LOG_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).CASHIER_ROOM_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).CONSULTANT_LOGINNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).CONSULTANT_USERNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ESTIMATE_TIME_FROM,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ESTIMATE_TIME_TO,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_DEPARTMENT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_GROUP_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_LOGINNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_ROOM_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_USERNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_USER_TITLE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXECUTE_WORKING_SHIFT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXE_DESK_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXE_SERVICE_MODULE_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXE_WORKING_SHIFT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).EXP_MEST_TEMPLATE_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_CAUSE_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_CAUSE_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_ID__DELETE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_SUB_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).ICD_TEXT,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).PARENT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).PRIORITY,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).PRIORITY_TYPE_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).REQUEST_DEPARTMENT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).REQUEST_LOGINNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).REQUEST_ROOM_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).REQUEST_USERNAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).REQUEST_USER_TITLE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).REQ_WORKING_SHIFT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).SERVICE_REQ_STT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).SERVICE_REQ_TYPE_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_APPOINTMENT_DATE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_HEIN_CARD_NUMBER,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_HEIN_MEDI_ORG_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_HEIN_MEDI_ORG_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_INSTRUCTION_NOTE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_IS_KSK_APPROVE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_KSK_CONTRACT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_KSK_IS_REQUIRED_APPROVAL,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_ADDRESS,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_AVATAR_URL,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CAREER_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CCCD_DATE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CCCD_NUMBER,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CCCD_PLACE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CLASSIFY_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CMND_DATE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CMND_NUMBER,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CMND_PLACE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_COMMUNE_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_COMMUNE_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_DISTRICT_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_DISTRICT_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_DOB,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_FIRST_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_GENDER_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_GENDER_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_IS_HAS_NOT_DAY_DOB,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_LAST_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_MILITARY_RANK_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_MOBILE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_NATIONAL_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_NATIONAL_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_PASSPORT_DATE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_PASSPORT_NUMBER,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_PASSPORT_PLACE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_PHONE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_POSITION_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_PROVINCE_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_PROVINCE_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_TYPE_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_UNSIGNED_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_WORK_PLACE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_PATIENT_WORK_PLACE_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_SERVICE_IDS,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_TREATMENT_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TDL_TREATMENT_TYPE_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TRACKING_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TRADITIONAL_ICD_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TRADITIONAL_ICD_NAME,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TRADITIONAL_ICD_SUB_CODE,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TRADITIONAL_ICD_TEXT,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TREATMENT_ID,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TREATMENT_INSTRUCTION,
                 V_MAP_REQ_13(V_SERE_SERV(I).SERVICE_REQ_ID).TREATMENT_TYPE_ID,
                 V_INTRUCTION_TIME) RETURN ID INTO V_SERVICE_REQ_ID;
            
              --INSERT HIS_SERE_SERV
              INSERT INTO HIS_SERE_SERV
                (ADD_PRICE,
                 AMOUNT,
                 APP_CREATOR,
                 APP_MODIFIER,
                 BLOOD_ID,
                 CREATE_TIME,
                 CREATOR,
                 DISCOUNT,
                 EKIP_ID,
                 EQUIPMENT_SET_ID,
                 EQUIPMENT_SET_ORDER,
                 EXECUTE_TIME,
                 EXP_MEST_MATERIAL_ID,
                 EXP_MEST_MEDICINE_ID,
                 GROUP_CODE,
                 HEIN_APPROVAL_ID,
                 HEIN_CARD_NUMBER,
                 HEIN_LIMIT_PRICE,
                 HEIN_LIMIT_RATIO,
                 HEIN_NORMAL_PRICE,
                 HEIN_PRICE,
                 HEIN_RATIO,
                 INVOICE_ID,
                 IS_ACTIVE,
                 IS_ADDITION,
                 IS_DELETE,
                 IS_EXPEND,
                 IS_NO_EXECUTE,
                 IS_NO_HEIN_DIFFERENCE,
                 IS_NO_PAY,
                 IS_OUT_PARENT_FEE,
                 IS_SENT_EXT,
                 IS_SPECIMEN,
                 JSON_PATIENT_TYPE_ALTER,
                 LIMIT_PRICE,
                 MATERIAL_ID,
                 MEDICINE_ID,
                 MODIFIER,
                 MODIFY_TIME,
                 ORIGINAL_PRICE,
                 OVERTIME_PRICE,
                 PACKAGE_ID,
                 PARENT_ID,
                 PATIENT_TYPE_ID,
                 PRICE,
                 PRIMARY_PATIENT_TYPE_ID,
                 PRIMARY_PRICE,
                 SERVICE_ID,
                 SERVICE_REQ_ID,
                 SHARE_COUNT,
                 STENT_ORDER,
                 TDL_ACTIVE_INGR_BHYT_CODE,
                 TDL_ACTIVE_INGR_BHYT_NAME,
                 TDL_BILL_OPTION,
                 TDL_EXECUTE_BRANCH_ID,
                 TDL_EXECUTE_DEPARTMENT_ID,
                 TDL_EXECUTE_GROUP_ID,
                 TDL_EXECUTE_ROOM_ID,
                 TDL_HEIN_ORDER,
                 TDL_HEIN_SERVICE_BHYT_CODE,
                 TDL_HEIN_SERVICE_BHYT_NAME,
                 TDL_HEIN_SERVICE_TYPE_ID,
                 TDL_HST_BHYT_CODE,
                 TDL_INTRUCTION_DATE,
                 TDL_INTRUCTION_TIME,
                 TDL_IS_MAIN_EXAM,
                 TDL_MEDICINE_BID_NUM_ORDER,
                 TDL_MEDICINE_CONCENTRA,
                 TDL_MEDICINE_PACKAGE_NUMBER,
                 TDL_MEDICINE_REGISTER_NUMBER,
                 TDL_PACS_TYPE_CODE,
                 TDL_PATIENT_ID,
                 TDL_REQUEST_DEPARTMENT_ID,
                 TDL_REQUEST_LOGINNAME,
                 TDL_REQUEST_ROOM_ID,
                 TDL_REQUEST_USERNAME,
                 TDL_SERVICE_CODE,
                 TDL_SERVICE_NAME,
                 TDL_SERVICE_REQ_CODE,
                 TDL_SERVICE_REQ_TYPE_ID,
                 TDL_SERVICE_TYPE_ID,
                 TDL_SERVICE_UNIT_ID,
                 TDL_SPECIALITY_CODE,
                 TDL_TREATMENT_CODE,
                 TDL_TREATMENT_ID,
                 VAT_RATIO,
                 EXPEND_TYPE_ID,
                 IS_USER_PACKAGE_PRICE,
                 PACKAGE_PRICE,
                 USER_PRICE,
                 IS_FUND_ACCEPTED,
                 PATIENT_PRICE_BHYT,
                 OTHER_SOURCE_PRICE,
                 TDL_MATERIAL_GROUP_BHYT,
                 TDL_IS_SPECIFIC_HEIN_PRICE,
                 IS_OTHER_SOURCE_PAID,
                 IS_NOT_PRES,
                 USE_ORIGINAL_UNIT_FOR_PRES,
                 AMOUNT_TEMP,
                 OTHER_PAY_SOURCE_ID,
                 TDL_SERVICE_TAX_RATE_TYPE,
                 CONFIG_HEIN_LIMIT_PRICE,
                 TDL_SERVICE_DESCRIPTION,
                 SERVICE_CONDITION_ID,
                 IS_ACCEPTING_NO_EXECUTE)
              VALUES
                (V_SERE_SERV(I).ADD_PRICE,
                 0,
                 V_SERE_SERV(I).APP_CREATOR,
                 V_SERE_SERV(I).APP_MODIFIER,
                 V_SERE_SERV(I).BLOOD_ID,
                 V_SERE_SERV(I).CREATE_TIME,
                 V_SERE_SERV(I).CREATOR,
                 V_SERE_SERV(I).DISCOUNT,
                 V_SERE_SERV(I).EKIP_ID,
                 V_SERE_SERV(I).EQUIPMENT_SET_ID,
                 V_SERE_SERV(I).EQUIPMENT_SET_ORDER,
                 V_SERE_SERV(I).EXECUTE_TIME,
                 V_SERE_SERV(I).EXP_MEST_MATERIAL_ID,
                 V_SERE_SERV(I).EXP_MEST_MEDICINE_ID,
                 V_SERE_SERV(I).GROUP_CODE,
                 V_SERE_SERV(I).HEIN_APPROVAL_ID,
                 V_SERE_SERV(I).HEIN_CARD_NUMBER,
                 V_SERE_SERV(I).HEIN_LIMIT_PRICE,
                 V_SERE_SERV(I).HEIN_LIMIT_RATIO,
                 V_SERE_SERV(I).HEIN_NORMAL_PRICE,
                 V_SERE_SERV(I).HEIN_PRICE,
                 V_SERE_SERV(I).HEIN_RATIO,
                 V_SERE_SERV(I).INVOICE_ID,
                 V_SERE_SERV(I).IS_ACTIVE,
                 V_SERE_SERV(I).IS_ADDITION,
                 V_SERE_SERV(I).IS_DELETE,
                 V_SERE_SERV(I).IS_EXPEND,
                 V_SERE_SERV(I).IS_NO_EXECUTE,
                 V_SERE_SERV(I).IS_NO_HEIN_DIFFERENCE,
                 V_SERE_SERV(I).IS_NO_PAY,
                 V_SERE_SERV(I).IS_OUT_PARENT_FEE,
                 V_SERE_SERV(I).IS_SENT_EXT,
                 V_SERE_SERV(I).IS_SPECIMEN,
                 V_SERE_SERV(I).JSON_PATIENT_TYPE_ALTER,
                 V_SERE_SERV(I).LIMIT_PRICE,
                 V_SERE_SERV(I).MATERIAL_ID,
                 V_SERE_SERV(I).MEDICINE_ID,
                 V_SERE_SERV(I).MODIFIER,
                 V_SERE_SERV(I).MODIFY_TIME,
                 V_SERE_SERV(I).ORIGINAL_PRICE,
                 V_SERE_SERV(I).OVERTIME_PRICE,
                 V_SERE_SERV(I).PACKAGE_ID,
                 V_SERE_SERV(I).PARENT_ID,
                 V_SERE_SERV(I).PATIENT_TYPE_ID,
                 V_SERE_SERV(I).PRICE,
                 V_SERE_SERV(I).PRIMARY_PATIENT_TYPE_ID,
                 V_SERE_SERV(I).PRIMARY_PRICE,
                 V_SERE_SERV(I).SERVICE_ID,
                 V_SERVICE_REQ_ID,
                 V_SERE_SERV(I).SHARE_COUNT,
                 V_SERE_SERV(I).STENT_ORDER,
                 V_SERE_SERV(I).TDL_ACTIVE_INGR_BHYT_CODE,
                 V_SERE_SERV(I).TDL_ACTIVE_INGR_BHYT_NAME,
                 V_SERE_SERV(I).TDL_BILL_OPTION,
                 V_SERE_SERV(I).TDL_EXECUTE_BRANCH_ID,
                 V_SERE_SERV(I).TDL_EXECUTE_DEPARTMENT_ID,
                 V_SERE_SERV(I).TDL_EXECUTE_GROUP_ID,
                 V_SERE_SERV(I).TDL_EXECUTE_ROOM_ID,
                 V_SERE_SERV(I).TDL_HEIN_ORDER,
                 V_SERE_SERV(I).TDL_HEIN_SERVICE_BHYT_CODE,
                 V_SERE_SERV(I).TDL_HEIN_SERVICE_BHYT_NAME,
                 V_SERE_SERV(I).TDL_HEIN_SERVICE_TYPE_ID,
                 V_SERE_SERV(I).TDL_HST_BHYT_CODE,
                 (V_INTRUCTION_TIME - MOD(V_INTRUCTION_TIME, 1000000)),
                 V_INTRUCTION_TIME,
                 V_SERE_SERV(I).TDL_IS_MAIN_EXAM,
                 V_SERE_SERV(I).TDL_MEDICINE_BID_NUM_ORDER,
                 V_SERE_SERV(I).TDL_MEDICINE_CONCENTRA,
                 V_SERE_SERV(I).TDL_MEDICINE_PACKAGE_NUMBER,
                 V_SERE_SERV(I).TDL_MEDICINE_REGISTER_NUMBER,
                 V_SERE_SERV(I).TDL_PACS_TYPE_CODE,
                 V_SERE_SERV(I).TDL_PATIENT_ID,
                 V_SERE_SERV(I).TDL_REQUEST_DEPARTMENT_ID,
                 V_SERE_SERV(I).TDL_REQUEST_LOGINNAME,
                 V_SERE_SERV(I).TDL_REQUEST_ROOM_ID,
                 V_SERE_SERV(I).TDL_REQUEST_USERNAME,
                 V_SERE_SERV(I).TDL_SERVICE_CODE,
                 V_SERE_SERV(I).TDL_SERVICE_NAME,
                 V_SERE_SERV(I).TDL_SERVICE_REQ_CODE,
                 V_SERE_SERV(I).TDL_SERVICE_REQ_TYPE_ID,
                 V_SERE_SERV(I).TDL_SERVICE_TYPE_ID,
                 V_SERE_SERV(I).TDL_SERVICE_UNIT_ID,
                 V_SERE_SERV(I).TDL_SPECIALITY_CODE,
                 V_SERE_SERV(I).TDL_TREATMENT_CODE,
                 V_SERE_SERV(I).TDL_TREATMENT_ID,
                 V_SERE_SERV(I).VAT_RATIO,
                 V_SERE_SERV(I).EXPEND_TYPE_ID,
                 V_SERE_SERV(I).IS_USER_PACKAGE_PRICE,
                 V_SERE_SERV(I).PACKAGE_PRICE,
                 V_SERE_SERV(I).USER_PRICE,
                 V_SERE_SERV(I).IS_FUND_ACCEPTED,
                 V_SERE_SERV(I).PATIENT_PRICE_BHYT,
                 V_SERE_SERV(I).OTHER_SOURCE_PRICE,
                 V_SERE_SERV(I).TDL_MATERIAL_GROUP_BHYT,
                 V_SERE_SERV(I).TDL_IS_SPECIFIC_HEIN_PRICE,
                 V_SERE_SERV(I).IS_OTHER_SOURCE_PAID,
                 V_SERE_SERV(I).IS_NOT_PRES,
                 V_SERE_SERV(I).USE_ORIGINAL_UNIT_FOR_PRES,
                 0,
                 V_SERE_SERV(I).OTHER_PAY_SOURCE_ID,
                 V_SERE_SERV(I).TDL_SERVICE_TAX_RATE_TYPE,
                 V_SERE_SERV(I).CONFIG_HEIN_LIMIT_PRICE,
                 V_SERE_SERV(I).TDL_SERVICE_DESCRIPTION,
                 V_SERE_SERV(I).SERVICE_CONDITION_ID,
                 V_SERE_SERV(I).IS_ACCEPTING_NO_EXECUTE);
            END IF;
          
            COMMIT;
          END IF;
        
        END LOOP;
      END IF;
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      PRO_INSERT_DB_LOG('PKG_UPDATE_BED_AMOUNT_TEMP', SQLCODE || '.' || SQLERRM, 'PRO_EXECUTE');
      COMMIT;
  END PRO_EXECUTE;
END PKG_UPDATE_BED_AMOUNT_TEMP;
/
