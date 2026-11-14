DELETE ACS_MODULE WHERE MODULE_LINK = 'HIS.Desktop.Plugins.MobaImpMestCreate';
UPDATE ACS_MODULE SET MODULE_NAME ='Loại mẫu bệnh phẩm(LIS)' WHERE MODULE_LINK = 'LIS.Desktop.Plugins.LisSampleType';
UPDATE ACS_MODULE SET MODULE_NAME ='Chặn xuất thuốc theo khoa' WHERE MODULE_LINK = 'HIS.Desktop.Plugins.HisMestMetyDepa';
COMMIT;