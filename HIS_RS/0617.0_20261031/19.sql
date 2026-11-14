INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ServiceExecute.IsResultLayoutV2', NULL,
'Bo cuc phien ban 2 cua man tra ket qua dich vu' || CHR(13) || CHR(10) ||
'- 1: Camera chiem tron ben trai, nut thao tac len phia tren cot anh, ba o thoi gian (TG bat dau / TG ket thuc / TG ket qua) chung mot dong hien du ngay gio, So phim va Co phim cung dong TG y lenh, o Ket luan rong toan tab va cao hon' || CHR(13) || CHR(10) ||
'- Khac 1: Giu nguyen giao dien cu', '01496',
'HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.IsResultLayoutV2');
