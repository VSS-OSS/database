INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK)
SELECT rt.ID, 'HIS.Desktop.Plugins.NcdWhoInformationList'
FROM HIS_ROOM_TYPE rt
WHERE rt.ROOM_TYPE_CODE = 'XL'
  AND NOT EXISTS (
        SELECT 1
        FROM HIS_ROOM_TYPE_MODULE m
        WHERE m.ROOM_TYPE_ID = rt.ID
          AND m.MODULE_LINK = 'HIS.Desktop.Plugins.NcdWhoInformationList'
    );

COMMIT;


INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK)
SELECT rt.ID, 'HIS.Desktop.Plugins.NcdWhoInformationList'
FROM HIS_ROOM_TYPE rt
WHERE rt.ROOM_TYPE_CODE = 'TN'
  AND NOT EXISTS (
        SELECT 1
        FROM HIS_ROOM_TYPE_MODULE m
        WHERE m.ROOM_TYPE_ID = rt.ID
          AND m.MODULE_LINK = 'HIS.Desktop.Plugins.NcdWhoInformationList'
    );

COMMIT;