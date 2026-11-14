INSERT INTO HIS_RS.HIS_CONFIG
    (ID, CREATE_TIME, MODIFY_TIME, CREATOR, MODIFIER, APP_CREATOR, APP_MODIFIER,
     IS_ACTIVE, IS_DELETE, KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE)
SELECT HIS_RS.HIS_CONFIG_SEQ.NEXTVAL,
       TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
       TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
       'ivt', 'ivt', 'MOS', 'MOS',
       1, 0,
       'HIS.Desktop.Plugins.TransactionBill.AutoLoadOrgAndTaxCodeByPatient',
       '1',
       '1',
       'Mo ta: Tu dong load thong tin don vi, ma so thue theo benh nhan khi thanh toan 1 so, thanh toan 2 so va xuat hoa don ban thuoc' || CHR(10) ||
       '1: Tu dong' || CHR(10) ||
       'Khac 1: Khong tu dong',
       (SELECT LPAD(NVL(MAX(TO_NUMBER(CONFIG_CODE)), 0) + 1, 5, '0')
          FROM HIS_RS.HIS_CONFIG
         WHERE REGEXP_LIKE(CONFIG_CODE, '^[0-9]+$'))
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM HIS_RS.HIS_CONFIG
     WHERE KEY = 'HIS.Desktop.Plugins.TransactionBill.AutoLoadOrgAndTaxCodeByPatient'
       AND IS_DELETE = 0
);
COMMIT;