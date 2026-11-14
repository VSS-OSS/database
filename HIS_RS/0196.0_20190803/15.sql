WHENEVER SQLERROR EXIT FAILURE

drop type "T_MEDICINE_BEAN";
/

create or replace TYPE "T_HIS_MEDICINE_BEAN" AS OBJECT
(
  AMOUNT                      NUMBER(19, 2),
  APP_CREATOR                 VARCHAR2(50 BYTE),
  APP_MODIFIER                VARCHAR2(50 BYTE),
  CREATE_TIME                 NUMBER(14, 0),
  CREATOR                     VARCHAR2(50 BYTE),
  DETACH_AMOUNT               NUMBER(19, 2),
  DETACH_KEY                  VARCHAR2(50 BYTE),
  EXP_MEST_MEDICINE_ID        NUMBER(19, 0),
  GROUP_CODE                  VARCHAR2(50 BYTE),
  ID                          NUMBER(19, 0),
  IS_ACTIVE                   NUMBER(2, 0),
  IS_CK                       NUMBER(2, 0),
  IS_DELETE                   NUMBER(2, 0),
  IS_TH                       NUMBER(2, 0),
  IS_USE                      NUMBER(2, 0),
  MEDICINE_ID                 NUMBER(19, 0),
  MEDI_STOCK_ID               NUMBER(19, 0),
  MODIFIER                    VARCHAR2(50 BYTE),
  MODIFY_TIME                 NUMBER(14, 0),
  SESSION_KEY                 VARCHAR2(200 BYTE),
  SESSION_TIME                NUMBER(14, 0),
  SOURCE_ID                   NUMBER(19, 0),
  TDL_IS_SALE_EQUAL_IMP_PRICE NUMBER(2, 0),
  TDL_MEDICINE_EXPIRED_DATE   NUMBER(14, 0),
  TDL_MEDICINE_IMP_PRICE      NUMBER(19, 4),
  TDL_MEDICINE_IMP_TIME       NUMBER(14, 0),
  TDL_MEDICINE_IMP_VAT_RATIO  NUMBER(19, 4),
  TDL_MEDICINE_IS_ACTIVE      NUMBER(2, 0),
  TDL_MEDICINE_TYPE_ID        NUMBER(19, 0),
  TDL_SERVICE_ID              NUMBER(19, 0),
  TDL_MEDICINE_REGISTER_NUMBER	VARCHAR2(500 BYTE),
  TDL_PACKAGE_NUMBER	VARCHAR2(100 BYTE)
)
;
/
create or replace TYPE "T_MEDICINE_BEAN" IS TABLE OF T_HIS_MEDICINE_BEAN;
/


drop type "T_MATERIAL_BEAN";
/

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
  TDL_MATERIAL_MAX_REUSE_COUNT	NUMBER(19,0),
  TDL_PACKAGE_NUMBER	VARCHAR2(100 BYTE)
)
;
/

create or replace TYPE "T_MATERIAL_BEAN" IS TABLE OF T_HIS_MATERIAL_BEAN;
/