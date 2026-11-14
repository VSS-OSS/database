INSERT INTO his_room_type_module (MODULE_LINK, ROOM_TYPE_ID)
SELECT 'HIS.Desktop.Plugins.WaitingScreenPttt', rt.ID
FROM his_room_type rt
WHERE rt.ROOM_TYPE_CODE = 'GI'
  AND NOT EXISTS (
        SELECT 1
        FROM his_room_type_module m
        WHERE m.MODULE_LINK  = 'HIS.Desktop.Plugins.WaitingScreenPttt'
          AND m.ROOM_TYPE_ID = rt.ID
      );
COMMIT;