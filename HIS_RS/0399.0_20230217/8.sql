CREATE OR REPLACE PACKAGE PKG_UPDATE_TDL_SERVICE AS

  /*
  VERSION: 3.0
  MODIFIER: NINHDD
  MODIFY_TIME: 14/02/2023
  DESCRIPTION: BO SUNG THONG TIN VAVCINE
  */

  PROCEDURE PRO_UPDATE_TDL_SERVICE(P_IS_UPDATE_LOCK_TREATMENT NUMBER,
                                   P_ID                       HIS_SERVICE.ID%TYPE,
                                   P_SERVICE_CODE             V_HIS_SERVICE.SERVICE_CODE%TYPE,
                                   P_SERVICE_NAME             V_HIS_SERVICE.SERVICE_NAME%TYPE,
                                   P_HEIN_SERVICE_BHYT_CODE   V_HIS_SERVICE.HEIN_SERVICE_BHYT_CODE%TYPE,
                                   P_HEIN_SERVICE_BHYT_NAME   V_HIS_SERVICE.HEIN_SERVICE_BHYT_NAME%TYPE,
                                   P_HEIN_ORDER               V_HIS_SERVICE.HEIN_ORDER%TYPE,
                                   P_SERVICE_TYPE_ID          V_HIS_SERVICE.SERVICE_TYPE_ID%TYPE,
                                   P_SERVICE_UNIT_ID          V_HIS_SERVICE.SERVICE_UNIT_ID%TYPE,
                                   P_HEIN_SERVICE_TYPE_ID     V_HIS_SERVICE.HEIN_SERVICE_TYPE_ID%TYPE,
                                   P_ACTIVE_INGR_BHYT_CODE    V_HIS_SERVICE.ACTIVE_INGR_BHYT_CODE%TYPE,
                                   P_ACTIVE_INGR_BHYT_NAME    V_HIS_SERVICE.ACTIVE_INGR_BHYT_NAME%TYPE,
                                   P_SPECIALITY_CODE          V_HIS_SERVICE.SPECIALITY_CODE%TYPE,
                                   P_HST_BHYT_CODE            V_HIS_SERVICE.HEIN_SERVICE_TYPE_BHYT_CODE%TYPE,
                                   P_PACS_TYPE_CODE           V_HIS_SERVICE.PACS_TYPE_CODE%TYPE,
                                   P_MODIFIER                 V_HIS_SERVICE.MODIFIER%TYPE,
                                   P_PACKAGE_ID               V_HIS_SERVICE.PACKAGE_ID%TYPE,
                                   P_IS_OTHER_SOURCE_PAID     V_HIS_SERVICE.IS_OTHER_SOURCE_PAID%TYPE,
                                   P_TAX_RATE_TYPE            V_HIS_SERVICE.TAX_RATE_TYPE%TYPE,
                                   P_DESCRIPTION              V_HIS_SERVICE.DESCRIPTION%TYPE,
                                   P_IS_VACCINE               V_HIS_SERVICE.IS_VACCINE%TYPE,
                                   P_RESULT                   OUT NUMBER);

END PKG_UPDATE_TDL_SERVICE;

/


CREATE OR REPLACE PACKAGE BODY PKG_UPDATE_TDL_SERVICE IS

  -- PRIVATE TYPE DECLARATIONS
  TYPE T_TREATMENT_ID IS TABLE OF NUMBER;
  V_TREATMENT_ID T_TREATMENT_ID;

  PROCEDURE PRO_UPDATE_TDL_SERVICE(P_IS_UPDATE_LOCK_TREATMENT NUMBER,
                                   P_ID                       HIS_SERVICE.ID%TYPE,
                                   P_SERVICE_CODE             V_HIS_SERVICE.SERVICE_CODE%TYPE,
                                   P_SERVICE_NAME             V_HIS_SERVICE.SERVICE_NAME%TYPE,
                                   P_HEIN_SERVICE_BHYT_CODE   V_HIS_SERVICE.HEIN_SERVICE_BHYT_CODE%TYPE,
                                   P_HEIN_SERVICE_BHYT_NAME   V_HIS_SERVICE.HEIN_SERVICE_BHYT_NAME%TYPE,
                                   P_HEIN_ORDER               V_HIS_SERVICE.HEIN_ORDER%TYPE,
                                   P_SERVICE_TYPE_ID          V_HIS_SERVICE.SERVICE_TYPE_ID%TYPE,
                                   P_SERVICE_UNIT_ID          V_HIS_SERVICE.SERVICE_UNIT_ID%TYPE,
                                   P_HEIN_SERVICE_TYPE_ID     V_HIS_SERVICE.HEIN_SERVICE_TYPE_ID%TYPE,
                                   P_ACTIVE_INGR_BHYT_CODE    V_HIS_SERVICE.ACTIVE_INGR_BHYT_CODE%TYPE,
                                   P_ACTIVE_INGR_BHYT_NAME    V_HIS_SERVICE.ACTIVE_INGR_BHYT_NAME%TYPE,
                                   P_SPECIALITY_CODE          V_HIS_SERVICE.SPECIALITY_CODE%TYPE,
                                   P_HST_BHYT_CODE            V_HIS_SERVICE.HEIN_SERVICE_TYPE_BHYT_CODE%TYPE,
                                   P_PACS_TYPE_CODE           V_HIS_SERVICE.PACS_TYPE_CODE%TYPE,
                                   P_MODIFIER                 V_HIS_SERVICE.MODIFIER%TYPE,
                                   P_PACKAGE_ID               V_HIS_SERVICE.PACKAGE_ID%TYPE,
                                   P_IS_OTHER_SOURCE_PAID     V_HIS_SERVICE.IS_OTHER_SOURCE_PAID%TYPE,
                                   P_TAX_RATE_TYPE            V_HIS_SERVICE.TAX_RATE_TYPE%TYPE,
                                   P_DESCRIPTION              V_HIS_SERVICE.DESCRIPTION%TYPE,
                                   P_IS_VACCINE               V_HIS_SERVICE.IS_VACCINE%TYPE,
                                   P_RESULT                   OUT NUMBER) AS
  
    V_DIFF   NUMBER := 0;
    V_START  NUMBER := 0;
    V_FINISH NUMBER := 0;
  BEGIN
    IF P_IS_UPDATE_LOCK_TREATMENT = 1 THEN
      SELECT DISTINCT (TDL_TREATMENT_ID) BULK COLLECT
        INTO V_TREATMENT_ID
        FROM HIS_SERE_SERV
       WHERE (IS_DELETE IS NULL OR IS_DELETE <> 1)
         AND SERVICE_REQ_ID IS NOT NULL
         AND SERVICE_ID = P_ID;
    ELSE
      SELECT ID BULK COLLECT INTO V_TREATMENT_ID FROM HIS_TREATMENT WHERE IS_ACTIVE = 1;
    END IF;
  
    --Update TDL cua bang HIS_SERE_SERV
    V_DIFF := V_TREATMENT_ID.COUNT;
    WHILE V_DIFF > 0 LOOP
      V_START := V_FINISH + 1;
      IF V_DIFF > 50 THEN
        V_FINISH := V_FINISH + 50;
      ELSE
        V_FINISH := V_FINISH + V_DIFF;
      END IF;
      FORALL i IN V_START .. V_FINISH
        UPDATE HIS_SERE_SERV
           SET TDL_SERVICE_CODE           = P_SERVICE_CODE,
               TDL_SERVICE_NAME           = P_SERVICE_NAME,
               TDL_HEIN_SERVICE_BHYT_CODE = P_HEIN_SERVICE_BHYT_CODE,
               TDL_HEIN_SERVICE_BHYT_NAME = P_HEIN_SERVICE_BHYT_NAME,
               TDL_HEIN_ORDER             = P_HEIN_ORDER,
               TDL_SERVICE_TYPE_ID        = P_SERVICE_TYPE_ID,
               TDL_SERVICE_UNIT_ID        = P_SERVICE_UNIT_ID,
               TDL_ACTIVE_INGR_BHYT_CODE  = P_ACTIVE_INGR_BHYT_CODE,
               TDL_ACTIVE_INGR_BHYT_NAME  = P_ACTIVE_INGR_BHYT_NAME,
               TDL_HEIN_SERVICE_TYPE_ID   = P_HEIN_SERVICE_TYPE_ID,
               TDL_SPECIALITY_CODE        = P_SPECIALITY_CODE,
               TDL_HST_BHYT_CODE          = P_HST_BHYT_CODE,
               TDL_PACS_TYPE_CODE         = P_PACS_TYPE_CODE,
               MODIFIER                   = P_MODIFIER,
               PACKAGE_ID                 = P_PACKAGE_ID,
               IS_OTHER_SOURCE_PAID       = P_IS_OTHER_SOURCE_PAID,
               TDL_SERVICE_TAX_RATE_TYPE  = P_TAX_RATE_TYPE,
               TDL_SERVICE_DESCRIPTION    = P_DESCRIPTION,
               TDL_IS_VACCINE             = P_IS_VACCINE
         WHERE (IS_DELETE IS NULL OR IS_DELETE <> 1)
           AND SERVICE_ID = P_ID
           AND SERVICE_REQ_ID IS NOT NULL
           AND TDL_TREATMENT_ID IN V_TREATMENT_ID(i);
      COMMIT;
      V_DIFF := V_TREATMENT_ID.COUNT - V_FINISH;
    END LOOP;
  
    --Update TDL cua bang HIS_SERE_SERV_DEPOSIT
    V_DIFF   := V_TREATMENT_ID.COUNT;
    V_FINISH := 0;
    WHILE V_DIFF > 0 LOOP
      V_START := V_FINISH + 1;
      IF V_DIFF > 50 THEN
        V_FINISH := V_FINISH + 50;
      ELSE
        V_FINISH := V_FINISH + V_DIFF;
      END IF;
      FORALL i IN V_START .. V_FINISH
        UPDATE HIS_SERE_SERV_DEPOSIT
           SET TDL_SERVICE_CODE         = P_SERVICE_CODE,
               TDL_SERVICE_NAME         = P_SERVICE_NAME,
               TDL_SERVICE_TYPE_ID      = P_SERVICE_TYPE_ID,
               TDL_SERVICE_UNIT_ID      = P_SERVICE_UNIT_ID,
               TDL_HEIN_SERVICE_TYPE_ID = P_HEIN_SERVICE_TYPE_ID,
               MODIFIER                 = P_MODIFIER
         WHERE (IS_DELETE IS NULL OR IS_DELETE <> 1)
           AND TDL_SERVICE_ID = P_ID
           AND TDL_TREATMENT_ID IS NOT NULL
           AND TDL_TREATMENT_ID IN V_TREATMENT_ID(i);
      COMMIT;
      V_DIFF := V_TREATMENT_ID.COUNT - V_FINISH;
    END LOOP;
  
    --Update TDL cua bang HIS_SESE_DEPO_REPAY
    V_DIFF   := V_TREATMENT_ID.COUNT;
    V_FINISH := 0;
    WHILE V_DIFF > 0 LOOP
      V_START := V_FINISH + 1;
      IF V_DIFF > 50 THEN
        V_FINISH := V_FINISH + 50;
      ELSE
        V_FINISH := V_FINISH + V_DIFF;
      END IF;
      FORALL i IN V_START .. V_FINISH
        UPDATE HIS_SESE_DEPO_REPAY
           SET TDL_SERVICE_CODE         = P_SERVICE_CODE,
               TDL_SERVICE_NAME         = P_SERVICE_NAME,
               TDL_SERVICE_TYPE_ID      = P_SERVICE_TYPE_ID,
               TDL_SERVICE_UNIT_ID      = P_SERVICE_UNIT_ID,
               TDL_HEIN_SERVICE_TYPE_ID = P_HEIN_SERVICE_TYPE_ID,
               MODIFIER                 = P_MODIFIER
         WHERE (IS_DELETE IS NULL OR IS_DELETE <> 1)
           AND TDL_SERVICE_ID = P_ID
           AND TDL_TREATMENT_ID IS NOT NULL
           AND TDL_TREATMENT_ID IN V_TREATMENT_ID(i);
      COMMIT;
      V_DIFF := V_TREATMENT_ID.COUNT - V_FINISH;
    END LOOP;
  
    P_RESULT := 1;
  EXCEPTION
    WHEN OTHERS THEN
      P_RESULT := 0;
      ROLLBACK;
      PRO_INSERT_DB_LOG('PRO_UPDATE_TDL_SERVICE', SQLCODE || ':' || SQLERRM || ':', 'ERROR');
  END PRO_UPDATE_TDL_SERVICE;
END PKG_UPDATE_TDL_SERVICE;

/
