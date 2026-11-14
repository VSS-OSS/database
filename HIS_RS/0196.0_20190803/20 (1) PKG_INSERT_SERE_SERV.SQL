WHENEVER SQLERROR EXIT FAILURE


CREATE OR REPLACE PACKAGE PKG_INSERT_SERE_SERV AS

  /*
    VERSION: 7
    MODIFIER: NINHDD
    MODIFY_TIME: 2019-07-29
    DESCRIPTION: THEM TRUONG DU LIEU
  */

  PROCEDURE PRO_EXECUTE(P_SERE_SERV IN OUT T_SERE_SERV,
                        P_RESULT    OUT NUMBER);

END PKG_INSERT_SERE_SERV;
/
CREATE OR REPLACE PACKAGE BODY PKG_INSERT_SERE_SERV AS

  PROCEDURE PRO_EXECUTE(P_SERE_SERV IN OUT T_SERE_SERV,
                        P_RESULT    OUT NUMBER) AS
    V_ID HIS_SERE_SERV.ID%TYPE;
  BEGIN
    IF P_SERE_SERV.COUNT > 0 THEN
      FOR indx IN 1 .. P_SERE_SERV.COUNT LOOP
        INSERT /*+ APPEND_VALUES */
        INTO HIS_SERE_SERV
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
           USE_ORIGINAL_UNIT_FOR_PRES)
        VALUES
          (P_SERE_SERV(indx).ADD_PRICE,
           P_SERE_SERV(indx).AMOUNT,
           P_SERE_SERV(indx).APP_CREATOR,
           P_SERE_SERV(indx).APP_MODIFIER,
           P_SERE_SERV(indx).BLOOD_ID,
           P_SERE_SERV(indx).CREATE_TIME,
           P_SERE_SERV(indx).CREATOR,
           P_SERE_SERV(indx).DISCOUNT,
           P_SERE_SERV(indx).EKIP_ID,
           P_SERE_SERV(indx).EQUIPMENT_SET_ID,
           P_SERE_SERV(indx).EQUIPMENT_SET_ORDER,
           P_SERE_SERV(indx).EXECUTE_TIME,
           P_SERE_SERV(indx).EXP_MEST_MATERIAL_ID,
           P_SERE_SERV(indx).EXP_MEST_MEDICINE_ID,
           P_SERE_SERV(indx).GROUP_CODE,
           P_SERE_SERV(indx).HEIN_APPROVAL_ID,
           P_SERE_SERV(indx).HEIN_CARD_NUMBER,
           P_SERE_SERV(indx).HEIN_LIMIT_PRICE,
           P_SERE_SERV(indx).HEIN_LIMIT_RATIO,
           P_SERE_SERV(indx).HEIN_NORMAL_PRICE,
           P_SERE_SERV(indx).HEIN_PRICE,
           P_SERE_SERV(indx).HEIN_RATIO,
           P_SERE_SERV(indx).INVOICE_ID,
           P_SERE_SERV(indx).IS_ACTIVE,
           P_SERE_SERV(indx).IS_ADDITION,
           P_SERE_SERV(indx).IS_DELETE,
           P_SERE_SERV(indx).IS_EXPEND,
           P_SERE_SERV(indx).IS_NO_EXECUTE,
           P_SERE_SERV(indx).IS_NO_HEIN_DIFFERENCE,
           P_SERE_SERV(indx).IS_NO_PAY,
           P_SERE_SERV(indx).IS_OUT_PARENT_FEE,
           P_SERE_SERV(indx).IS_SENT_EXT,
           P_SERE_SERV(indx).IS_SPECIMEN,
           P_SERE_SERV(indx).JSON_PATIENT_TYPE_ALTER,
           P_SERE_SERV(indx).LIMIT_PRICE,
           P_SERE_SERV(indx).MATERIAL_ID,
           P_SERE_SERV(indx).MEDICINE_ID,
           P_SERE_SERV(indx).MODIFIER,
           P_SERE_SERV(indx).MODIFY_TIME,
           P_SERE_SERV(indx).ORIGINAL_PRICE,
           P_SERE_SERV(indx).OVERTIME_PRICE,
           P_SERE_SERV(indx).PACKAGE_ID,
           P_SERE_SERV(indx).PARENT_ID,
           P_SERE_SERV(indx).PATIENT_TYPE_ID,
           P_SERE_SERV(indx).PRICE,
           P_SERE_SERV(indx).PRIMARY_PATIENT_TYPE_ID,
           P_SERE_SERV(indx).PRIMARY_PRICE,
           P_SERE_SERV(indx).SERVICE_ID,
           P_SERE_SERV(indx).SERVICE_REQ_ID,
           P_SERE_SERV(indx).SHARE_COUNT,
           P_SERE_SERV(indx).STENT_ORDER,
           P_SERE_SERV(indx).TDL_ACTIVE_INGR_BHYT_CODE,
           P_SERE_SERV(indx).TDL_ACTIVE_INGR_BHYT_NAME,
           P_SERE_SERV(indx).TDL_BILL_OPTION,
           P_SERE_SERV(indx).TDL_EXECUTE_BRANCH_ID,
           P_SERE_SERV(indx).TDL_EXECUTE_DEPARTMENT_ID,
           P_SERE_SERV(indx).TDL_EXECUTE_GROUP_ID,
           P_SERE_SERV(indx).TDL_EXECUTE_ROOM_ID,
           P_SERE_SERV(indx).TDL_HEIN_ORDER,
           P_SERE_SERV(indx).TDL_HEIN_SERVICE_BHYT_CODE,
           P_SERE_SERV(indx).TDL_HEIN_SERVICE_BHYT_NAME,
           P_SERE_SERV(indx).TDL_HEIN_SERVICE_TYPE_ID,
           P_SERE_SERV(indx).TDL_HST_BHYT_CODE,
           P_SERE_SERV(indx).TDL_INTRUCTION_DATE,
           P_SERE_SERV(indx).TDL_INTRUCTION_TIME,
           P_SERE_SERV(indx).TDL_IS_MAIN_EXAM,
           P_SERE_SERV(indx).TDL_MEDICINE_BID_NUM_ORDER,
           P_SERE_SERV(indx).TDL_MEDICINE_CONCENTRA,
           P_SERE_SERV(indx).TDL_MEDICINE_PACKAGE_NUMBER,
           P_SERE_SERV(indx).TDL_MEDICINE_REGISTER_NUMBER,
           P_SERE_SERV(indx).TDL_PACS_TYPE_CODE,
           P_SERE_SERV(indx).TDL_PATIENT_ID,
           P_SERE_SERV(indx).TDL_REQUEST_DEPARTMENT_ID,
           P_SERE_SERV(indx).TDL_REQUEST_LOGINNAME,
           P_SERE_SERV(indx).TDL_REQUEST_ROOM_ID,
           P_SERE_SERV(indx).TDL_REQUEST_USERNAME,
           P_SERE_SERV(indx).TDL_SERVICE_CODE,
           P_SERE_SERV(indx).TDL_SERVICE_NAME,
           P_SERE_SERV(indx).TDL_SERVICE_REQ_CODE,
           P_SERE_SERV(indx).TDL_SERVICE_REQ_TYPE_ID,
           P_SERE_SERV(indx).TDL_SERVICE_TYPE_ID,
           P_SERE_SERV(indx).TDL_SERVICE_UNIT_ID,
           P_SERE_SERV(indx).TDL_SPECIALITY_CODE,
           P_SERE_SERV(indx).TDL_TREATMENT_CODE,
           P_SERE_SERV(indx).TDL_TREATMENT_ID,
           P_SERE_SERV(indx).VAT_RATIO,
           P_SERE_SERV(indx).EXPEND_TYPE_ID,
           P_SERE_SERV(indx).IS_USER_PACKAGE_PRICE,
           P_SERE_SERV(indx).PACKAGE_PRICE,
           P_SERE_SERV(indx).USER_PRICE,
           P_SERE_SERV(indx).IS_FUND_ACCEPTED,
           P_SERE_SERV(indx).PATIENT_PRICE_BHYT,
           P_SERE_SERV(indx).OTHER_SOURCE_PRICE,
           P_SERE_SERV(indx).TDL_MATERIAL_GROUP_BHYT,
           P_SERE_SERV(indx).TDL_IS_SPECIFIC_HEIN_PRICE,
           P_SERE_SERV(indx).IS_OTHER_SOURCE_PAID,
           P_SERE_SERV(indx).IS_NOT_PRES,
           P_SERE_SERV(indx).USE_ORIGINAL_UNIT_FOR_PRES)
        RETURNING ID INTO V_ID;
        P_SERE_SERV(indx).ID := V_ID;
      END LOOP;
      P_RESULT := 1;
    ELSE
      P_SERE_SERV := T_SERE_SERV();
      P_RESULT    := 0;
      PRO_INSERT_DB_LOG('PKG_INSERT_SERE_SERV',
                        'DU LIEU GUI VAO RONG.',
                        'PRO_EXECUTE');
      COMMIT;
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      P_SERE_SERV := T_SERE_SERV();
      P_RESULT    := 0;
      ROLLBACK;
      PRO_INSERT_DB_LOG('PKG_INSERT_SERE_SERV',
                        SQLCODE || '.' || SQLERRM,
                        'PRO_EXECUTE');
      COMMIT;
  END PRO_EXECUTE;

END PKG_INSERT_SERE_SERV;
/
