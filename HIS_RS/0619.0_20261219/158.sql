-- TN-263 (TTYT Cam Khe): man "Danh sach khai bao luu tru" (HIS.Desktop.Plugins.KhaiBaoLuuTruList) mo o loai phong Buong benh (GI), cung cho voi man Buong benh.
INSERT INTO HIS_RS.HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK)
SELECT ID, 'HIS.Desktop.Plugins.KhaiBaoLuuTruList' FROM HIS_RS.HIS_ROOM_TYPE
 WHERE ROOM_TYPE_CODE = 'GI'
   AND NOT EXISTS (SELECT 1 FROM HIS_RS.HIS_ROOM_TYPE_MODULE
                    WHERE MODULE_LINK = 'HIS.Desktop.Plugins.KhaiBaoLuuTruList' AND ROOM_TYPE_ID = HIS_RS.HIS_ROOM_TYPE.ID);

COMMIT;