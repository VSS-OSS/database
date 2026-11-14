UPDATE HIS_CONFIG C1
SET C1.VALUE = '- %TREATMENT_CODE%' || NVL(C1.VALUE,'')
WHERE 
C1.KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.BuyerNameOption'
AND C1.VALUE NOT LIKE '%TREATMENT_CODE%'
AND (SELECT TO_CHAR(NVL(C2.VALUE,NVL(C2.DEFAULT_VALUE,0))) FROM HIS_CONFIG C2 WHERE C2.KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.IsViewTreatmentCode') = '1';

DELETE FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.IsViewTreatmentCode';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) SELECT 'HIS.Desktop.Plugins.Library.ElectronicBill.BuyerCodeOption', '1',
'Cấu hình hiển thị mã người mua' || CHR(13) || CHR(10) ||
'- 1: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'- 2: Mã điều trị' || CHR(13) || CHR(10) ||
'- Khác 1,2: để trống.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.BuyerCodeOption');

COMMIT;