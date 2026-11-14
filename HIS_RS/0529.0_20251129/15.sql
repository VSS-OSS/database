INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.AupVersion', '', 
'Cấu hình version backend AUP. Giá trị v2 là version phiên bản 2 tải từng phần. Giá trị khác: version AUP v1 cũ tải file nén' , '01215',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AupVersion');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Aup.BaseUri', '', 
'Địa chỉ backend AUP (áp dựng cho cả phiên bản aup v1 và aup v2)' , '01216',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Aup.BaseUri');

COMMIT;
