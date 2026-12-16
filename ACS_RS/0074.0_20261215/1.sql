-- vCong57943: BVNTP - man Giay ra vien rieng (HIS.Desktop.Plugins.TreatmentOutPaper), mo tu menu chuot phai Buong benh.
-- Khong thuoc nhom, khong hien tren thanh menu (giong HIS.Desktop.Plugins.UpdatePatientClassify). Vien gan module cho vai tro duoc phep sua giay ra vien.
INSERT INTO ACS_MODULE (MODULE_NAME, MODULE_LINK, ICON_LINK, IS_VISIBLE, APPLICATION_ID, MODULE_GROUP_ID)
SELECT N'Giấy ra viện', 'HIS.Desktop.Plugins.TreatmentOutPaper', NULL, NULL,
       (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS'),
       NULL
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM ACS_MODULE WHERE MODULE_LINK = 'HIS.Desktop.Plugins.TreatmentOutPaper');

COMMIT;
