CREATE OR REPLACE PACKAGE PKG_INSERT_MATERIAL_BEAN AS

  /*
    VERSION: 1
    MODIFIER: NINHDD
    MODIFY_TIME: 2018-02-22
    DESCRIPTION: TAO MOI
  */

  PROCEDURE PRO_EXECUTE(P_MATERIAL_BEAN IN OUT T_MATERIAL_BEAN,
                        P_RESULT        OUT NUMBER);

END PKG_INSERT_MATERIAL_BEAN;
/
CREATE OR REPLACE PACKAGE BODY PKG_INSERT_MATERIAL_BEAN AS

  PROCEDURE PRO_EXECUTE(P_MATERIAL_BEAN IN OUT T_MATERIAL_BEAN,
                        P_RESULT        OUT NUMBER) AS
    V_ID HIS_MATERIAL_BEAN.ID%TYPE;
  BEGIN
    IF P_MATERIAL_BEAN.COUNT > 0 THEN
      FOR indx IN 1 .. P_MATERIAL_BEAN.COUNT LOOP
        INSERT /*+ APPEND_VALUES */
        INTO HIS_MATERIAL_BEAN
          (AMOUNT,
           APP_CREATOR,
           APP_MODIFIER,
           CREATE_TIME,
           CREATOR,
           DETACH_AMOUNT,
           DETACH_KEY,
           EXP_MEST_MATERIAL_ID,
           GROUP_CODE,
           IS_ACTIVE,
           IS_CK,
           IS_DELETE,
           IS_TH,
           IS_USE,
           MATERIAL_ID,
           MEDI_STOCK_ID,
           MODIFIER,
           MODIFY_TIME,
           SESSION_KEY,
           SESSION_TIME,
           SOURCE_ID,
           TDL_IS_SALE_EQUAL_IMP_PRICE,
           TDL_MATERIAL_EXPIRED_DATE,
           TDL_MATERIAL_IMP_PRICE,
           TDL_MATERIAL_IMP_TIME,
           TDL_MATERIAL_IMP_VAT_RATIO,
           TDL_MATERIAL_IS_ACTIVE,
           TDL_MATERIAL_TYPE_ID,
           TDL_SERVICE_ID)
        VALUES
          (P_MATERIAL_BEAN(indx).AMOUNT,
           P_MATERIAL_BEAN(indx).APP_CREATOR,
           P_MATERIAL_BEAN(indx).APP_MODIFIER,
           P_MATERIAL_BEAN(indx).CREATE_TIME,
           P_MATERIAL_BEAN(indx).CREATOR,
           P_MATERIAL_BEAN(indx).DETACH_AMOUNT,
           P_MATERIAL_BEAN(indx).DETACH_KEY,
           P_MATERIAL_BEAN(indx).EXP_MEST_MATERIAL_ID,
           P_MATERIAL_BEAN(indx).GROUP_CODE,
           P_MATERIAL_BEAN(indx).IS_ACTIVE,
           P_MATERIAL_BEAN(indx).IS_CK,
           P_MATERIAL_BEAN(indx).IS_DELETE,
           P_MATERIAL_BEAN(indx).IS_TH,
           P_MATERIAL_BEAN(indx).IS_USE,
           P_MATERIAL_BEAN(indx).MATERIAL_ID,
           P_MATERIAL_BEAN(indx).MEDI_STOCK_ID,
           P_MATERIAL_BEAN(indx).MODIFIER,
           P_MATERIAL_BEAN(indx).MODIFY_TIME,
           P_MATERIAL_BEAN(indx).SESSION_KEY,
           P_MATERIAL_BEAN(indx).SESSION_TIME,
           P_MATERIAL_BEAN(indx).SOURCE_ID,
           P_MATERIAL_BEAN(indx).TDL_IS_SALE_EQUAL_IMP_PRICE,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_EXPIRED_DATE,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_IMP_PRICE,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_IMP_TIME,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_IMP_VAT_RATIO,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_IS_ACTIVE,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_TYPE_ID,
           P_MATERIAL_BEAN(indx).TDL_SERVICE_ID)
        RETURNING ID INTO V_ID;
        P_MATERIAL_BEAN(indx).ID := V_ID;
      END LOOP;
      P_RESULT := 1;
    ELSE
      PRO_INSERT_DB_LOG('PKG_INSERT_MATERIAL_BEAN',
                        'DU LIEU GUI VAO RONG.',
                        'PRO_EXECUTE');
      COMMIT;
      P_MATERIAL_BEAN := NULL;
      P_RESULT        := 0;
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      ROLLBACK;
      PRO_INSERT_DB_LOG('PKG_INSERT_MATERIAL_BEAN',
                        SQLCODE || '.' || SQLERRM,
                        'PRO_EXECUTE');
      COMMIT;
      P_MATERIAL_BEAN := NULL;
      P_RESULT        := 0;
  END PRO_EXECUTE;

END PKG_INSERT_MATERIAL_BEAN;
/
