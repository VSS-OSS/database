WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.DESKTOP.HIS_EXP_MEST.SHOW_DETAIL_WHEN_CLICK_ON_ROW', '0', 'Có hiển thị popup thông tin thuốc/vật tư khi click vào 1 dòng trên "Danh sách xuất" hay không. 1 - Có, 0 - Không', 'HIS.Desktop.Plugins.HisExportMestMedicine');