-- TN-263 (TTYT Cam Khe): man moi "Danh sach khai bao luu tru" (HIS.Desktop.Plugins.KhaiBaoLuuTruList), nhom menu Buong giuong.
-- BN noi tru dang nam buong cua khoa, vao dieu tri hom nay/hom qua; tich ho so chua gui/gui loi de gui khai bao luu tru Bo Cong an.
INSERT INTO ACS_MODULE (MODULE_NAME, MODULE_LINK, ICON_LINK, IS_VISIBLE, IS_ANONYMOUS, APPLICATION_ID, MODULE_GROUP_ID)
SELECT N'Danh sách khai báo lưu trú', 'HIS.Desktop.Plugins.KhaiBaoLuuTruList', 'benh-an.png',
       1, 1,
       (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS'),
       (SELECT MAX(ID) FROM ACS_MODULE_GROUP WHERE MODULE_GROUP_CODE = 'BG')
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ACS_MODULE WHERE MODULE_LINK = 'HIS.Desktop.Plugins.KhaiBaoLuuTruList');

COMMIT;