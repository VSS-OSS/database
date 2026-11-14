INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TRANS_REQ.AUTO_ROUND_AMOUNT_OPTION', '0', 
'Tùy chọn cách làm tròn số tiền trong trường hợp có giá trị sau phần thập phân:'|| CHR(13) || CHR(10) ||
'- 1: Trong trường hợp phần thập phân lớn hơn hoặc bằng 0.5 thì làm tròn lên, nếu nhỏ hơn 0.5 thì làm tròn xuống' || CHR(13) || CHR(10) ||
'- Khác 1: Luôn làm tròn lên số nguyên nhỏ nhất mà lớn hơn hoặc bằng giá trị được làm tròn.', '01064',  'HIS.Desktop.Plugins.TreatmentFinish, HIS.Desktop.Plugins.AssignPrescriptionPK, HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANS_REQ.AUTO_ROUND_AMOUNT_OPTION');
