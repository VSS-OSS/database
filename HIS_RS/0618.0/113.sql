-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/40.sql (r13156, dieplv1, Nov 14)
UPDATE HIS_RS.HIS_CONFIG
   SET VALUE         = NULL,
       DEFAULT_VALUE = '0',
       MODIFY_TIME   = TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
       MODIFIER      = 'ivt',
       APP_MODIFIER  = 'MOS'
 WHERE KEY = 'HIS.Desktop.Plugins.TransactionBill.AutoLoadOrgAndTaxCodeByPatient'
   AND IS_DELETE = 0
   AND DBMS_LOB.SUBSTR(VALUE, 10, 1) = '1'
   AND MODIFIER = 'ivt';
COMMIT;
