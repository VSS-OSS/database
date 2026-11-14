INSERT INTO ACS_MODULE (
    ID,
    CREATE_TIME, CREATOR, APP_CREATOR,
    IS_ACTIVE, IS_DELETE,
    MODULE_NAME, MODULE_LINK,
    IS_VISIBLE, IS_LEAF,
    PARENT_ID, MODULE_GROUP_ID, NUM_ORDER,
    APPLICATION_ID
)
SELECT
    ACS_MODULE_SEQ.NEXTVAL,
    TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
    'DEPLOY',
    'DEPLOY_SCRIPT',
    1,                                          
    0,                                          
    N'Tính tiền giường tự động',
    'HIS.Desktop.Plugins.BedFeeCalculator',
    0,                                         
    1,                                         
    NULL,                                       
    NULL,                                       
    NULL,                                       
    2                                           
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM ACS_MODULE
     WHERE MODULE_LINK = 'HIS.Desktop.Plugins.BedFeeCalculator'
       AND APPLICATION_ID = 2
);

COMMIT;