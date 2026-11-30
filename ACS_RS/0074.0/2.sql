-- vCong59403: BV HAGL - man moi "Xu ly yeu cau kham/cls/pttt" ban theo dich vu (HIS.Desktop.Plugins.ExecuteRoomV2), trung ten man cu, phan biet bang MODULE_LINK, moi dich vu mot dong.
-- Bieu tuong va nhom menu lay theo man Xu ly yeu cau (HIS.Desktop.Plugins.ExecuteRoom). Module chua gan cho vai tro nao, quan tri cap quyen sau khi trien khai.
INSERT INTO ACS_MODULE (MODULE_NAME, MODULE_LINK, ICON_LINK, IS_VISIBLE, APPLICATION_ID, MODULE_GROUP_ID)
SELECT N'Xử lý yêu cầu khám/cls/pttt', 'HIS.Desktop.Plugins.ExecuteRoomV2',
       (SELECT MAX(ICON_LINK) FROM ACS_MODULE WHERE MODULE_LINK = 'HIS.Desktop.Plugins.ExecuteRoom'),
       1,
       (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS'),
       (SELECT MAX(MODULE_GROUP_ID) FROM ACS_MODULE WHERE MODULE_LINK = 'HIS.Desktop.Plugins.ExecuteRoom')
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ACS_MODULE WHERE MODULE_LINK = 'HIS.Desktop.Plugins.ExecuteRoomV2');

COMMIT;
