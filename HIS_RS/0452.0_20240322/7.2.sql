CREATE OR REPLACE TYPE "T_HIS_BCS_MATY_REQ_DT" AS OBJECT (
    ID                       NUMBER(19,0),
    CREATE_TIME              NUMBER(14,0),
    MODIFY_TIME              NUMBER(14,0),
    CREATOR                  VARCHAR2(50 BYTE),
    MODIFIER                 VARCHAR2(50 BYTE),
    APP_CREATOR              VARCHAR2(50 BYTE),
    APP_MODIFIER             VARCHAR2(50 BYTE),
    IS_ACTIVE                NUMBER(2,0),
    IS_DELETE                NUMBER(2,0),
    GROUP_CODE               VARCHAR2(50 BYTE),
    EXP_MEST_MATERIAL_ID     NUMBER(19,0),
    EXP_MEST_MATY_REQ_ID     NUMBER(19,0),
    AMOUNT                   NUMBER(23,6),
    TDL_XBTT_EXP_MEST_ID     NUMBER(19,0),
    TDL_XBTT_EXP_MEST_CODE   VARCHAR2(12 BYTE)
);
/
CREATE OR REPLACE TYPE "T_HIS_BCS_MATY_REQ_REQ" AS OBJECT (
    ID                         NUMBER(19,0),
    CREATE_TIME                NUMBER(14,0),
    MODIFY_TIME                NUMBER(14,0),
    CREATOR                    VARCHAR2(50 BYTE),
    MODIFIER                   VARCHAR2(50 BYTE),
    APP_CREATOR                VARCHAR2(50 BYTE),
    APP_MODIFIER               VARCHAR2(50 BYTE),
    IS_ACTIVE                  NUMBER(2,0),
    IS_DELETE                  NUMBER(2,0),
    GROUP_CODE                 VARCHAR2(50 BYTE),
    EXP_MEST_MATY_REQ_ID       NUMBER(19,0),
    PRE_EXP_MEST_MATY_REQ_ID   NUMBER(19,0),
    AMOUNT                     NUMBER(23,6),
    TDL_XBTT_EXP_MEST_ID       NUMBER(19,0),
    TDL_XBTT_EXP_MEST_CODE     VARCHAR2(12 BYTE)
);
/
CREATE OR REPLACE TYPE "T_HIS_BCS_METY_REQ_DT" AS OBJECT (
    ID                       NUMBER(19,0),
    CREATE_TIME              NUMBER(14,0),
    MODIFY_TIME              NUMBER(14,0),
    CREATOR                  VARCHAR2(50 BYTE),
    MODIFIER                 VARCHAR2(50 BYTE),
    APP_CREATOR              VARCHAR2(50 BYTE),
    APP_MODIFIER             VARCHAR2(50 BYTE),
    IS_ACTIVE                NUMBER(2,0),
    IS_DELETE                NUMBER(2,0),
    GROUP_CODE               VARCHAR2(50 BYTE),
    EXP_MEST_MEDICINE_ID     NUMBER(19,0),
    EXP_MEST_METY_REQ_ID     NUMBER(19,0),
    AMOUNT                   NUMBER(23,6),
    TDL_XBTT_EXP_MEST_ID     NUMBER(19,0),
    TDL_XBTT_EXP_MEST_CODE   VARCHAR2(12 BYTE)
);
/
CREATE OR REPLACE TYPE "T_HIS_BCS_METY_REQ_REQ" AS OBJECT (
    ID                         NUMBER(19,0),
    CREATE_TIME                NUMBER(14,0),
    MODIFY_TIME                NUMBER(14,0),
    CREATOR                    VARCHAR2(50 BYTE),
    MODIFIER                   VARCHAR2(50 BYTE),
    APP_CREATOR                VARCHAR2(50 BYTE),
    APP_MODIFIER               VARCHAR2(50 BYTE),
    IS_ACTIVE                  NUMBER(2,0),
    IS_DELETE                  NUMBER(2,0),
    GROUP_CODE                 VARCHAR2(50 BYTE),
    EXP_MEST_METY_REQ_ID       NUMBER(19,0),
    PRE_EXP_MEST_METY_REQ_ID   NUMBER(19,0),
    AMOUNT                     NUMBER(23,6),
    TDL_XBTT_EXP_MEST_ID       NUMBER(19,0),
    TDL_XBTT_EXP_MEST_CODE     VARCHAR2(20 BYTE)
);
/
CREATE OR REPLACE TYPE "T_BCS_MATY_REQ_DT" IS TABLE OF T_HIS_BCS_MATY_REQ_DT;
/
CREATE OR REPLACE TYPE "T_BCS_MATY_REQ_REQ" IS TABLE OF T_HIS_BCS_MATY_REQ_REQ;
/
CREATE OR REPLACE TYPE "T_BCS_METY_REQ_DT" IS TABLE OF T_HIS_BCS_METY_REQ_DT;
/
CREATE OR REPLACE TYPE "T_BCS_METY_REQ_REQ" IS TABLE OF T_HIS_BCS_METY_REQ_REQ;