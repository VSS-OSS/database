INSERT INTO ACS_RS.ACS_MODULE (
    ID,
    CREATE_TIME,
    IS_ACTIVE,
    IS_DELETE,
    MODULE_NAME,
    MODULE_LINK,
    IS_VISIBLE,
    IS_LEAF,
    PARENT_ID,
    APPLICATION_ID,
    MODULE_GROUP_ID,
    ICON_LINK,
    NUM_ORDER,
    CREATOR,
    APP_CREATOR
)
SELECT
    ACS_RS.ACS_MODULE_SEQ.NEXTVAL,
    TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
    M.IS_ACTIVE,
    M.IS_DELETE,
    N'Giám định bảo hiểm y tế v2',
    'HIS.Desktop.Plugins.TreatmentInspectionV2',
    M.IS_VISIBLE,
    M.IS_LEAF,
    M.PARENT_ID,
    M.APPLICATION_ID,
    M.MODULE_GROUP_ID,
    M.ICON_LINK,
    M.NUM_ORDER,
    USER,
    'ACS'
FROM ACS_RS.ACS_MODULE M
WHERE M.ID = 4121
  AND NOT EXISTS (
      SELECT 1
      FROM ACS_RS.ACS_MODULE X
      WHERE X.MODULE_LINK = 'HIS.Desktop.Plugins.TreatmentInspectionV2'
  );

COMMIT;