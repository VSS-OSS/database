-- vCong59403: BV HAGL - man moi "Xu ly yeu cau kham/cls/pttt V2" (HIS.Desktop.Plugins.ExecuteRoomV2) mo o loai phong XL (phong kham/cls/pttt).
INSERT INTO HIS_RS.HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK)
SELECT 1, 'HIS.Desktop.Plugins.ExecuteRoomV2' FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM HIS_RS.HIS_ROOM_TYPE_MODULE
                    WHERE MODULE_LINK = 'HIS.Desktop.Plugins.ExecuteRoomV2' AND ROOM_TYPE_ID = 1);

COMMIT;
