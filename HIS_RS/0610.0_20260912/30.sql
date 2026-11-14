INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.BrowseExportTicket.CheckBloodRhOption', '',
'Cảnh báo/Chặn khi duyệt túi máu khác nhóm Rh đã kê cho bệnh nhân tại màn Duyệt phiếu xuất. 0: không kiểm tra (mặc định); 1: cảnh báo, vẫn cho bổ sung; khác 0,1: chặn, không cho bổ sung', '01405',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BrowseExportTicket.CheckBloodRhOption');
COMMIT;