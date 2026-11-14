CREATE OR REPLACE PACKAGE PKG_UPDATE_SERE_SERV AS

  /*
    VERSION: 11
    MODIFIER: NINHDD
    MODIFY_TIME: 2024-04-22
    DESCRIPTION: THEM THAM SO CAP NHAT
  */

  PROCEDURE PRO_EXECUTE(P_SERE_SERV IN OUT T_SERE_SERV, P_RESULT OUT NUMBER, P_IS_DELETE NUMBER);

END PKG_UPDATE_SERE_SERV;
/
CREATE OR REPLACE PACKAGE BODY PKG_UPDATE_SERE_SERV AS

  PROCEDURE PRO_EXECUTE(P_SERE_SERV IN OUT T_SERE_SERV, P_RESULT OUT NUMBER, P_IS_DELETE NUMBER) AS
  BEGIN
    IF P_SERE_SERV.COUNT > 0 THEN
      FORALL I IN 1 .. P_SERE_SERV.COUNT
        UPDATE HIS_SERE_SERV
           SET ADD_PRICE                    = P_SERE_SERV(I).ADD_PRICE,
               AMOUNT                       = P_SERE_SERV(I).AMOUNT,
               APP_CREATOR                  = P_SERE_SERV(I).APP_CREATOR,
               APP_MODIFIER                 = P_SERE_SERV(I).APP_MODIFIER,
               BLOOD_ID                     = P_SERE_SERV(I).BLOOD_ID,
               CREATE_TIME                  = P_SERE_SERV(I).CREATE_TIME,
               CREATOR                      = P_SERE_SERV(I).CREATOR,
               DISCOUNT                     = P_SERE_SERV(I).DISCOUNT,
               EKIP_ID                      = P_SERE_SERV(I).EKIP_ID,
               EQUIPMENT_SET_ID             = P_SERE_SERV(I).EQUIPMENT_SET_ID,
               EQUIPMENT_SET_ORDER          = P_SERE_SERV(I).EQUIPMENT_SET_ORDER,
               EXECUTE_TIME                 = P_SERE_SERV(I).EXECUTE_TIME,
               EXP_MEST_MATERIAL_ID         = P_SERE_SERV(I).EXP_MEST_MATERIAL_ID,
               EXP_MEST_MEDICINE_ID         = P_SERE_SERV(I).EXP_MEST_MEDICINE_ID,
               GROUP_CODE                   = P_SERE_SERV(I).GROUP_CODE,
               HEIN_APPROVAL_ID             = P_SERE_SERV(I).HEIN_APPROVAL_ID,
               HEIN_CARD_NUMBER             = P_SERE_SERV(I).HEIN_CARD_NUMBER,
               HEIN_LIMIT_PRICE             = P_SERE_SERV(I).HEIN_LIMIT_PRICE,
               HEIN_LIMIT_RATIO             = P_SERE_SERV(I).HEIN_LIMIT_RATIO,
               HEIN_NORMAL_PRICE            = P_SERE_SERV(I).HEIN_NORMAL_PRICE,
               HEIN_PRICE                   = P_SERE_SERV(I).HEIN_PRICE,
               HEIN_RATIO                   = P_SERE_SERV(I).HEIN_RATIO,
               INVOICE_ID                   = P_SERE_SERV(I).INVOICE_ID,
               IS_ACTIVE                    = P_SERE_SERV(I).IS_ACTIVE,
               IS_ADDITION                  = P_SERE_SERV(I).IS_ADDITION,
               IS_DELETE                    = P_SERE_SERV(I).IS_DELETE,
               IS_EXPEND                    = P_SERE_SERV(I).IS_EXPEND,
               IS_NO_EXECUTE                = P_SERE_SERV(I).IS_NO_EXECUTE,
               IS_NO_HEIN_DIFFERENCE        = P_SERE_SERV(I).IS_NO_HEIN_DIFFERENCE,
               IS_NO_PAY                    = P_SERE_SERV(I).IS_NO_PAY,
               IS_OUT_PARENT_FEE            = P_SERE_SERV(I).IS_OUT_PARENT_FEE,
               IS_SENT_EXT                  = P_SERE_SERV(I).IS_SENT_EXT,
               IS_SPECIMEN                  = P_SERE_SERV(I).IS_SPECIMEN,
               JSON_PATIENT_TYPE_ALTER      = P_SERE_SERV(I).JSON_PATIENT_TYPE_ALTER,
               LIMIT_PRICE                  = P_SERE_SERV(I).LIMIT_PRICE,
               MATERIAL_ID                  = P_SERE_SERV(I).MATERIAL_ID,
               MEDICINE_ID                  = P_SERE_SERV(I).MEDICINE_ID,
               MODIFIER                     = P_SERE_SERV(I).MODIFIER,
               MODIFY_TIME                  = P_SERE_SERV(I).MODIFY_TIME,
               ORIGINAL_PRICE               = P_SERE_SERV(I).ORIGINAL_PRICE,
               OVERTIME_PRICE               = P_SERE_SERV(I).OVERTIME_PRICE,
               PACKAGE_ID                   = P_SERE_SERV(I).PACKAGE_ID,
               PARENT_ID                    = P_SERE_SERV(I).PARENT_ID,
               PATIENT_TYPE_ID              = P_SERE_SERV(I).PATIENT_TYPE_ID,
               PRICE                        = P_SERE_SERV(I).PRICE,
               PRIMARY_PATIENT_TYPE_ID      = P_SERE_SERV(I).PRIMARY_PATIENT_TYPE_ID,
               PRIMARY_PRICE                = P_SERE_SERV(I).PRIMARY_PRICE,
               SERVICE_ID                   = P_SERE_SERV(I).SERVICE_ID,
               SERVICE_REQ_ID               = P_SERE_SERV(I).SERVICE_REQ_ID,
               SHARE_COUNT                  = P_SERE_SERV(I).SHARE_COUNT,
               STENT_ORDER                  = P_SERE_SERV(I).STENT_ORDER,
               TDL_ACTIVE_INGR_BHYT_CODE    = P_SERE_SERV(I).TDL_ACTIVE_INGR_BHYT_CODE,
               TDL_ACTIVE_INGR_BHYT_NAME    = P_SERE_SERV(I).TDL_ACTIVE_INGR_BHYT_NAME,
               TDL_BILL_OPTION              = P_SERE_SERV(I).TDL_BILL_OPTION,
               TDL_EXECUTE_BRANCH_ID        = P_SERE_SERV(I).TDL_EXECUTE_BRANCH_ID,
               TDL_EXECUTE_DEPARTMENT_ID    = P_SERE_SERV(I).TDL_EXECUTE_DEPARTMENT_ID,
               TDL_EXECUTE_GROUP_ID         = P_SERE_SERV(I).TDL_EXECUTE_GROUP_ID,
               TDL_EXECUTE_ROOM_ID          = P_SERE_SERV(I).TDL_EXECUTE_ROOM_ID,
               TDL_HEIN_ORDER               = P_SERE_SERV(I).TDL_HEIN_ORDER,
               TDL_HEIN_SERVICE_BHYT_CODE   = P_SERE_SERV(I).TDL_HEIN_SERVICE_BHYT_CODE,
               TDL_HEIN_SERVICE_BHYT_NAME   = P_SERE_SERV(I).TDL_HEIN_SERVICE_BHYT_NAME,
               TDL_HEIN_SERVICE_TYPE_ID     = P_SERE_SERV(I).TDL_HEIN_SERVICE_TYPE_ID,
               TDL_HST_BHYT_CODE            = P_SERE_SERV(I).TDL_HST_BHYT_CODE,
               TDL_INTRUCTION_DATE          = P_SERE_SERV(I).TDL_INTRUCTION_DATE,
               TDL_INTRUCTION_TIME          = P_SERE_SERV(I).TDL_INTRUCTION_TIME,
               TDL_IS_MAIN_EXAM             = P_SERE_SERV(I).TDL_IS_MAIN_EXAM,
               TDL_MEDICINE_BID_NUM_ORDER   = P_SERE_SERV(I).TDL_MEDICINE_BID_NUM_ORDER,
               TDL_MEDICINE_CONCENTRA       = P_SERE_SERV(I).TDL_MEDICINE_CONCENTRA,
               TDL_MEDICINE_PACKAGE_NUMBER  = P_SERE_SERV(I).TDL_MEDICINE_PACKAGE_NUMBER,
               TDL_MEDICINE_REGISTER_NUMBER = P_SERE_SERV(I).TDL_MEDICINE_REGISTER_NUMBER,
               TDL_PACS_TYPE_CODE           = P_SERE_SERV(I).TDL_PACS_TYPE_CODE,
               TDL_PATIENT_ID               = P_SERE_SERV(I).TDL_PATIENT_ID,
               TDL_REQUEST_DEPARTMENT_ID    = P_SERE_SERV(I).TDL_REQUEST_DEPARTMENT_ID,
               TDL_REQUEST_LOGINNAME        = P_SERE_SERV(I).TDL_REQUEST_LOGINNAME,
               TDL_REQUEST_ROOM_ID          = P_SERE_SERV(I).TDL_REQUEST_ROOM_ID,
               TDL_REQUEST_USERNAME         = P_SERE_SERV(I).TDL_REQUEST_USERNAME,
               TDL_SERVICE_CODE             = P_SERE_SERV(I).TDL_SERVICE_CODE,
               TDL_SERVICE_NAME             = P_SERE_SERV(I).TDL_SERVICE_NAME,
               TDL_SERVICE_REQ_CODE         = P_SERE_SERV(I).TDL_SERVICE_REQ_CODE,
               TDL_SERVICE_REQ_TYPE_ID      = P_SERE_SERV(I).TDL_SERVICE_REQ_TYPE_ID,
               TDL_SERVICE_TYPE_ID          = P_SERE_SERV(I).TDL_SERVICE_TYPE_ID,
               TDL_SERVICE_UNIT_ID          = P_SERE_SERV(I).TDL_SERVICE_UNIT_ID,
               TDL_SPECIALITY_CODE          = P_SERE_SERV(I).TDL_SPECIALITY_CODE,
               TDL_TREATMENT_CODE           = P_SERE_SERV(I).TDL_TREATMENT_CODE,
               TDL_TREATMENT_ID             = P_SERE_SERV(I).TDL_TREATMENT_ID,
               VAT_RATIO                    = P_SERE_SERV(I).VAT_RATIO,
               EXPEND_TYPE_ID               = P_SERE_SERV(I).EXPEND_TYPE_ID,
               IS_USER_PACKAGE_PRICE        = P_SERE_SERV(I).IS_USER_PACKAGE_PRICE,
               PACKAGE_PRICE                = P_SERE_SERV(I).PACKAGE_PRICE,
               USER_PRICE                   = P_SERE_SERV(I).USER_PRICE,
               IS_FUND_ACCEPTED             = P_SERE_SERV(I).IS_FUND_ACCEPTED,
               PATIENT_PRICE_BHYT           = P_SERE_SERV(I).PATIENT_PRICE_BHYT,
               OTHER_SOURCE_PRICE           = P_SERE_SERV(I).OTHER_SOURCE_PRICE,
               TDL_MATERIAL_GROUP_BHYT      = P_SERE_SERV(I).TDL_MATERIAL_GROUP_BHYT,
               TDL_IS_SPECIFIC_HEIN_PRICE   = P_SERE_SERV(I).TDL_IS_SPECIFIC_HEIN_PRICE,
               IS_OTHER_SOURCE_PAID         = P_SERE_SERV(I).IS_OTHER_SOURCE_PAID,
               IS_NOT_PRES                  = P_SERE_SERV(I).IS_NOT_PRES,
               USE_ORIGINAL_UNIT_FOR_PRES   = P_SERE_SERV(I).USE_ORIGINAL_UNIT_FOR_PRES,
               AMOUNT_TEMP                  = P_SERE_SERV(I).AMOUNT_TEMP,
               OTHER_PAY_SOURCE_ID          = P_SERE_SERV(I).OTHER_PAY_SOURCE_ID,
               TDL_SERVICE_TAX_RATE_TYPE    = P_SERE_SERV(I).TDL_SERVICE_TAX_RATE_TYPE,
               CONFIG_HEIN_LIMIT_PRICE      = P_SERE_SERV(I).CONFIG_HEIN_LIMIT_PRICE,
               TDL_SERVICE_DESCRIPTION      = P_SERE_SERV(I).TDL_SERVICE_DESCRIPTION,
               SERVICE_CONDITION_ID         = P_SERE_SERV(I).SERVICE_CONDITION_ID,
               IS_ACCEPTING_NO_EXECUTE      = P_SERE_SERV(I).IS_ACCEPTING_NO_EXECUTE,
               IS_NOT_USE_BHYT              = P_SERE_SERV(I).IS_NOT_USE_BHYT,
               TDL_RATION_TIME_ID           = P_SERE_SERV(I).TDL_RATION_TIME_ID,
               TDL_IS_VACCINE               = P_SERE_SERV(I).TDL_IS_VACCINE,
               ACTUAL_PRICE                 = P_SERE_SERV(I).ACTUAL_PRICE,
               ASSIGN_NUM_ORDER             = P_SERE_SERV(I).ASSIGN_NUM_ORDER,
               PATIENT_PACKAGE_ID             = P_SERE_SERV(I).PATIENT_PACKAGE_ID
         WHERE ID = P_SERE_SERV(I).ID
           AND (P_IS_DELETE = 1 OR NVL(IS_DELETE, 0) = 0);
    
      P_RESULT := 1;
    ELSE
      PRO_INSERT_DB_LOG('PKG_UPDATE_SERE_SERV', 'DU LIEU GUI VAO RONG.', 'PRO_EXECUTE');
      COMMIT;
      P_SERE_SERV := T_SERE_SERV();
      P_RESULT    := 0;
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      PRO_INSERT_DB_LOG('PKG_UPDATE_SERE_SERV', SQLCODE || '.' || SQLERRM, 'PRO_EXECUTE');
      COMMIT;
      P_SERE_SERV := T_SERE_SERV();
      P_RESULT    := 0;
  END PRO_EXECUTE;

END PKG_UPDATE_SERE_SERV;
/
