create or replace package PKG_INSERT_SERVICE is

  /*
    VERSION: 2
    MODIFIER: NINHDD
    MODIFY_TIME: 2024-11-14
    DESCRIPTION: THEM TRUONG DU LIEU
    NOTE_MODIFY: 
  */

  PROCEDURE PRO_EXECUTE(P_SERVICE IN OUT T_SERVICE, P_RESULT OUT NUMBER);

end PKG_INSERT_SERVICE;
/
create or replace package body PKG_INSERT_SERVICE is

  PROCEDURE PRO_EXECUTE(P_SERVICE IN OUT T_SERVICE, P_RESULT OUT NUMBER) AS
    V_ID HIS_SERVICE.ID%TYPE;
  BEGIN
    IF P_SERVICE.COUNT > 0 THEN
      FOR indx IN 1 .. P_SERVICE.COUNT LOOP
        INSERT /*+ APPEND_VALUES */
        INTO HIS_SERVICE
          (AGE_FROM,
           AGE_TO,
           APP_CREATOR,
           APP_MODIFIER,
           BILL_OPTION,
           BILL_PATIENT_TYPE_ID,
           CAPACITY,
           COGS,
           CREATE_TIME,
           CREATOR,
           ESTIMATE_DURATION,
           EXE_SERVICE_MODULE_ID,
           GENDER_ID,
           GROUP_CODE,
           HEIN_LIMIT_PRICE,
           HEIN_LIMIT_PRICE_INTR_TIME,
           HEIN_LIMIT_PRICE_IN_TIME,
           HEIN_LIMIT_PRICE_OLD,
           HEIN_LIMIT_RATIO,
           HEIN_LIMIT_RATIO_OLD,
           HEIN_ORDER,
           HEIN_SERVICE_BHYT_CODE,
           HEIN_SERVICE_BHYT_NAME,
           HEIN_SERVICE_TYPE_ID,
           ICD_CM_ID,
           IS_ACTIVE,
           IS_ALLOW_EXPEND,
           IS_DELETE,
           IS_KIDNEY,
           IS_LEAF,
           IS_MULTI_REQUEST,
           IS_NO_HEIN_LIMIT_FOR_SPECIAL,
           IS_OTHER_SOURCE_PAID,
           IS_OUT_PARENT_FEE,
           IS_SPECIFIC_HEIN_PRICE,
           IS_USE_SERVICE_HEIN,
           MAX_EXPEND,
           MIN_DURATION,
           MODIFIER,
           MODIFY_TIME,
           NOTICE,
           NUMBER_OF_FILM,
           NUM_ORDER,
           PACKAGE_ID,
           PACKAGE_PRICE,
           PACS_TYPE_CODE,
           PARENT_ID,
           PTTT_GROUP_ID,
           PTTT_METHOD_ID,
           REVENUE_DEPARTMENT_ID,
           SERVICE_CODE,
           SERVICE_NAME,
           SERVICE_TYPE_ID,
           SERVICE_UNIT_ID,
           SPECIALITY_CODE,
           DESCRIPTION,
           ATTACH_ASSIGN_PRINT_TYPE_CODE,
           IS_ANTIBIOTIC_RESISTANCE,
           DIIM_TYPE_ID,
           FUEX_TYPE_ID,
           TAX_RATE_TYPE,
           IS_SPLIT_SERVICE_REQ,
           IS_ENABLE_ASSIGN_PRICE,
           IS_AUTO_FINISH,
           PROCESS_CODE,
           TEST_TYPE_ID,
           IS_OUT_OF_DRG,
           IS_CONDITIONED,
           MIN_PROCESS_TIME,
           IS_NOT_CHANGE_BILL_PATY,
           IS_SPLIT_SERVICE,
           OTHER_PAY_SOURCE_ID,
           OTHER_PAY_SOURCE_ICDS,
           BODY_PART_IDS,
           TESTING_TECHNIQUE,
           IS_OUT_OF_MANAGEMENT,
           MUST_BE_CONSULTED,
           SUIM_INDEX_ID,
           TEST_COVID_TYPE,
           MAX_PROCESS_TIME,
           IS_DISALLOWANCE_NO_EXECUTE,
           IS_NOT_SHOW_TRACKING,
           FILM_SIZE_ID,
           IS_AUTO_EXPEND,
           IS_BLOCK_DEPARTMENT_TRAN,
           WARNING_SAMPLING_TIME,
           APPLIED_PATIENT_TYPE_IDS,
           DEFAULT_PATIENT_TYPE_ID,
           MAX_TOTAL_PROCESS_TIME,
           ALLOW_SIMULTANEITY,
           SAMPLE_TYPE_CODE,
           MIN_PROC_TIME_EXCEPT_PATY_IDS,
           MAX_PROC_TIME_EXCEPT_PATY_IDS,
           MAX_AMOUNT,
           RATION_GROUP_ID,
           RATION_SYMBOL,
           ALLOW_SEND_PACS,
           DO_NOT_USE_BHYT,
           IS_NOT_REQUIRED_COMPLETE,
           PETROLEUM_CODE,
           PETROLEUM_NAME,
           BHYT_WHITELIST_CODES,
           APPLIED_PATIENT_CLASSIFY_IDS,
           TOTAL_TIME_EXCEPT_PATY_IDS,
           EMR_FORM_CODES)
        VALUES
          (P_SERVICE(indx).AGE_FROM,
           P_SERVICE(indx).AGE_TO,
           P_SERVICE(indx).APP_CREATOR,
           P_SERVICE(indx).APP_MODIFIER,
           P_SERVICE(indx).BILL_OPTION,
           P_SERVICE(indx).BILL_PATIENT_TYPE_ID,
           P_SERVICE(indx).CAPACITY,
           P_SERVICE(indx).COGS,
           P_SERVICE(indx).CREATE_TIME,
           P_SERVICE(indx).CREATOR,
           P_SERVICE(indx).ESTIMATE_DURATION,
           P_SERVICE(indx).EXE_SERVICE_MODULE_ID,
           P_SERVICE(indx).GENDER_ID,
           P_SERVICE(indx).GROUP_CODE,
           P_SERVICE(indx).HEIN_LIMIT_PRICE,
           P_SERVICE(indx).HEIN_LIMIT_PRICE_INTR_TIME,
           P_SERVICE(indx).HEIN_LIMIT_PRICE_IN_TIME,
           P_SERVICE(indx).HEIN_LIMIT_PRICE_OLD,
           P_SERVICE(indx).HEIN_LIMIT_RATIO,
           P_SERVICE(indx).HEIN_LIMIT_RATIO_OLD,
           P_SERVICE(indx).HEIN_ORDER,
           P_SERVICE(indx).HEIN_SERVICE_BHYT_CODE,
           P_SERVICE(indx).HEIN_SERVICE_BHYT_NAME,
           P_SERVICE(indx).HEIN_SERVICE_TYPE_ID,
           P_SERVICE(indx).ICD_CM_ID,
           P_SERVICE(indx).IS_ACTIVE,
           P_SERVICE(indx).IS_ALLOW_EXPEND,
           P_SERVICE(indx).IS_DELETE,
           P_SERVICE(indx).IS_KIDNEY,
           P_SERVICE(indx).IS_LEAF,
           P_SERVICE(indx).IS_MULTI_REQUEST,
           P_SERVICE(indx).IS_NO_HEIN_LIMIT_FOR_SPECIAL,
           P_SERVICE(indx).IS_OTHER_SOURCE_PAID,
           P_SERVICE(indx).IS_OUT_PARENT_FEE,
           P_SERVICE(indx).IS_SPECIFIC_HEIN_PRICE,
           P_SERVICE(indx).IS_USE_SERVICE_HEIN,
           P_SERVICE(indx).MAX_EXPEND,
           P_SERVICE(indx).MIN_DURATION,
           P_SERVICE(indx).MODIFIER,
           P_SERVICE(indx).MODIFY_TIME,
           P_SERVICE(indx).NOTICE,
           P_SERVICE(indx).NUMBER_OF_FILM,
           P_SERVICE(indx).NUM_ORDER,
           P_SERVICE(indx).PACKAGE_ID,
           P_SERVICE(indx).PACKAGE_PRICE,
           P_SERVICE(indx).PACS_TYPE_CODE,
           P_SERVICE(indx).PARENT_ID,
           P_SERVICE(indx).PTTT_GROUP_ID,
           P_SERVICE(indx).PTTT_METHOD_ID,
           P_SERVICE(indx).REVENUE_DEPARTMENT_ID,
           P_SERVICE(indx).SERVICE_CODE,
           P_SERVICE(indx).SERVICE_NAME,
           P_SERVICE(indx).SERVICE_TYPE_ID,
           P_SERVICE(indx).SERVICE_UNIT_ID,
           P_SERVICE(indx).SPECIALITY_CODE,
           P_SERVICE(indx).DESCRIPTION,
           P_SERVICE(indx).ATTACH_ASSIGN_PRINT_TYPE_CODE,
           P_SERVICE(indx).IS_ANTIBIOTIC_RESISTANCE,
           P_SERVICE(indx).DIIM_TYPE_ID,
           P_SERVICE(indx).FUEX_TYPE_ID,
           P_SERVICE(indx).TAX_RATE_TYPE,
           P_SERVICE(indx).IS_SPLIT_SERVICE_REQ,
           P_SERVICE(indx).IS_ENABLE_ASSIGN_PRICE,
           P_SERVICE(indx).IS_AUTO_FINISH,
           P_SERVICE(indx).PROCESS_CODE,
           P_SERVICE(indx).TEST_TYPE_ID,
           P_SERVICE(indx).IS_OUT_OF_DRG,
           P_SERVICE(indx).IS_CONDITIONED,
           P_SERVICE(indx).MIN_PROCESS_TIME,
           P_SERVICE(indx).IS_NOT_CHANGE_BILL_PATY,
           P_SERVICE(indx).IS_SPLIT_SERVICE,
           P_SERVICE(indx).OTHER_PAY_SOURCE_ID,
           P_SERVICE(indx).OTHER_PAY_SOURCE_ICDS,
           P_SERVICE(indx).BODY_PART_IDS,
           P_SERVICE(indx).TESTING_TECHNIQUE,
           P_SERVICE(indx).IS_OUT_OF_MANAGEMENT,
           P_SERVICE(indx).MUST_BE_CONSULTED,
           P_SERVICE(indx).SUIM_INDEX_ID,
           P_SERVICE(indx).TEST_COVID_TYPE,
           P_SERVICE(indx).MAX_PROCESS_TIME,
           P_SERVICE(indx).IS_DISALLOWANCE_NO_EXECUTE,
           P_SERVICE(indx).IS_NOT_SHOW_TRACKING,
           P_SERVICE(indx).FILM_SIZE_ID,
           P_SERVICE(indx).IS_AUTO_EXPEND,
           P_SERVICE(indx).IS_BLOCK_DEPARTMENT_TRAN,
           P_SERVICE(indx).WARNING_SAMPLING_TIME,
           P_SERVICE(indx).APPLIED_PATIENT_TYPE_IDS,
           P_SERVICE(indx).DEFAULT_PATIENT_TYPE_ID,
           P_SERVICE(indx).MAX_TOTAL_PROCESS_TIME,
           P_SERVICE(indx).ALLOW_SIMULTANEITY,
           P_SERVICE(indx).SAMPLE_TYPE_CODE,
           P_SERVICE(indx).MIN_PROC_TIME_EXCEPT_PATY_IDS,
           P_SERVICE(indx).MAX_PROC_TIME_EXCEPT_PATY_IDS,
           P_SERVICE(indx).MAX_AMOUNT,
           P_SERVICE(indx).RATION_GROUP_ID,
           P_SERVICE(indx).RATION_SYMBOL,
           P_SERVICE(indx).ALLOW_SEND_PACS,
           P_SERVICE(indx).DO_NOT_USE_BHYT,
           P_SERVICE(indx).IS_NOT_REQUIRED_COMPLETE,
           P_SERVICE(indx).PETROLEUM_CODE,
           P_SERVICE(indx).PETROLEUM_NAME,
           P_SERVICE(indx).BHYT_WHITELIST_CODES,
           P_SERVICE(indx).APPLIED_PATIENT_CLASSIFY_IDS,
           P_SERVICE(indx).TOTAL_TIME_EXCEPT_PATY_IDS,
           P_SERVICE(indx).EMR_FORM_CODES)
        RETURNING ID INTO V_ID;
        P_SERVICE(indx).ID := V_ID;
        IF P_SERVICE(indx).PARENT_ID IS NOT NULL THEN
          UPDATE HIS_SERVICE
             SET IS_LEAF = NULL
           WHERE ID = P_SERVICE(indx).PARENT_ID
             AND IS_LEAF = 1;
        END IF;
      END LOOP;
      P_RESULT := 1;
    ELSE
      P_SERVICE := T_SERVICE();
      P_RESULT  := 0;
      PRO_INSERT_DB_LOG('PKG_INSERT_SERVICE', 'DU LIEU GUI VAO RONG.', 'PRO_EXECUTE');
      COMMIT;
    END IF;
  
  EXCEPTION
    WHEN OTHERS THEN
      P_SERVICE := T_SERVICE();
      P_RESULT  := 0;
      ROLLBACK;
      PRO_INSERT_DB_LOG('PKG_INSERT_SERVICE', SQLCODE || '.' || SQLERRM, 'PRO_EXECUTE');
      COMMIT;
  END PRO_EXECUTE;

end PKG_INSERT_SERVICE;
/
