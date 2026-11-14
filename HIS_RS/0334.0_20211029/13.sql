CREATE OR REPLACE package PKG_INSERT_SERVICE is

  /*
    VERSION: 1
    MODIFIER: NINHDD
    MODIFY_TIME: 2019-08-13
    DESCRIPTION: TAO MOI
    NOTE_MODIFY: 
  */

  PROCEDURE PRO_EXECUTE(P_SERVICE IN OUT T_SERVICE, P_RESULT OUT NUMBER);

end PKG_INSERT_SERVICE;


/


CREATE OR REPLACE package body PKG_INSERT_SERVICE is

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
           ATTACH_ASSIGN_PRINT_TYPE_CODE)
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
           P_SERVICE(indx).ATTACH_ASSIGN_PRINT_TYPE_CODE)
        RETURNING ID INTO V_ID;
        P_SERVICE(indx).ID := V_ID;
        IF P_SERVICE(indx).PARENT_ID IS NOT NULL THEN
			UPDATE HIS_SERVICE SET IS_LEAF = NULL WHERE ID = P_SERVICE(indx).PARENT_ID AND IS_LEAF = 1;
		END IF;
      END LOOP;
      P_RESULT := 1;
    ELSE
      P_SERVICE := T_SERVICE();
      P_RESULT    := 0;
      PRO_INSERT_DB_LOG('PKG_INSERT_SERVICE', 'DU LIEU GUI VAO RONG.', 'PRO_EXECUTE');
      COMMIT;
    END IF;

  EXCEPTION
    WHEN OTHERS THEN
      P_SERVICE := T_SERVICE();
      P_RESULT    := 0;
      ROLLBACK;
      PRO_INSERT_DB_LOG('PKG_INSERT_SERVICE', SQLCODE || '.' || SQLERRM, 'PRO_EXECUTE');
      COMMIT;
  END PRO_EXECUTE;

end PKG_INSERT_SERVICE;
/
