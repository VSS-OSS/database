drop type "HIS_RS"."T_MATERIAL_BEAN" ;
drop type "HIS_RS"."T_HIS_MATERIAL_BEAN" ;

create or replace TYPE "T_HIS_MATERIAL_BEAN" AS OBJECT
(
  AMOUNT                      NUMBER(23, 6),
  APP_CREATOR                 VARCHAR2(50 BYTE),
  APP_MODIFIER                VARCHAR2(50 BYTE),
  CREATE_TIME                 NUMBER(14, 0),
  CREATOR                     VARCHAR2(50 BYTE),
  DETACH_AMOUNT               NUMBER(19, 2),
  DETACH_KEY                  VARCHAR2(50 BYTE),
  EXP_MEST_MATERIAL_ID        NUMBER(19, 0),
  GROUP_CODE                  VARCHAR2(50 BYTE),
  ID                          NUMBER(19, 0),
  IS_ACTIVE                   NUMBER(2, 0),
  IS_CK                       NUMBER(2, 0),
  IS_DELETE                   NUMBER(2, 0),
  IS_TH                       NUMBER(2, 0),
  IS_USE                      NUMBER(2, 0),
  MATERIAL_ID                 NUMBER(19, 0),
  MEDI_STOCK_ID               NUMBER(19, 0),
  MODIFIER                    VARCHAR2(50 BYTE),
  MODIFY_TIME                 NUMBER(14, 0),
  SESSION_KEY                 VARCHAR2(200 BYTE),
  SESSION_TIME                NUMBER(14, 0),
  SOURCE_ID                   NUMBER(19, 0),
  TDL_IS_SALE_EQUAL_IMP_PRICE NUMBER(2, 0),
  TDL_MATERIAL_EXPIRED_DATE   NUMBER(14, 0),
  TDL_MATERIAL_IMP_PRICE      NUMBER(19, 4),
  TDL_MATERIAL_IMP_TIME       NUMBER(14, 0),
  TDL_MATERIAL_IMP_VAT_RATIO  NUMBER(19, 4),
  TDL_MATERIAL_IS_ACTIVE      NUMBER(2, 0),
  TDL_MATERIAL_TYPE_ID        NUMBER(19, 0),
  TDL_SERVICE_ID              NUMBER(19, 0),
  SERIAL_NUMBER	              VARCHAR2(50 BYTE),
  REMAIN_REUSE_COUNT	      NUMBER(19,0),
  TDL_MATERIAL_MAX_REUSE_COUNT	NUMBER(19,0)
)
;
/
create or replace TYPE "T_MATERIAL_BEAN" IS TABLE OF T_HIS_MATERIAL_BEAN;
/

create or replace PACKAGE BODY PKG_INSERT_MATERIAL_BEAN AS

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
           TDL_SERVICE_ID,
           SERIAL_NUMBER,
           REMAIN_REUSE_COUNT,
           TDL_MATERIAL_MAX_REUSE_COUNT)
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
           P_MATERIAL_BEAN(indx).TDL_SERVICE_ID,
           P_MATERIAL_BEAN(indx).SERIAL_NUMBER,
           P_MATERIAL_BEAN(indx).REMAIN_REUSE_COUNT,
           P_MATERIAL_BEAN(indx).TDL_MATERIAL_MAX_REUSE_COUNT)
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
