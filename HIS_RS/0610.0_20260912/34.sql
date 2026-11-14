INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK)
SELECT 1, 'HIS.Desktop.Plugins.PaanExecuteList' FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM HIS_ROOM_TYPE_MODULE
                    WHERE MODULE_LINK = 'HIS.Desktop.Plugins.PaanExecuteList'
                      AND ROOM_TYPE_ID = 1);

COMMIT;