update acs_module set is_visible = 1 where module_link in ('HIS.Desktop.Plugins.HisManufacturer','HIS.Desktop.Plugins.HisMedicineLine');
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'NDM') where module_link = 'HIS.Desktop.Plugins.EkipTemp';
update acs_module set icon_link = 'kham.png' where module_link = 'HIS.Desktop.Plugins.HisExamServiceTemp';
update acs_module set icon_link = 'cham-soc.png' where module_link = 'HIS.Desktop.Plugins.HisCareTemp';
update acs_module set icon_link = 'thuoc.png' where module_link = 'HIS.Desktop.Plugins.HisExpMestTemplate';
update acs_module set icon_link = 'y-te.png' where module_link = 'HIS.Desktop.Plugins.SereServTemplate';
update acs_module set icon_link = 'benh-an.png', module_name = 'Tờ điều trị mẫu' where module_link = 'HIS.Desktop.Plugins.HisTrackingTemp';

update acs_module set icon_link = 'ky.png' where module_link = 'EMR.Desktop.Plugins.ImportEmrSigner';
update acs_module set module_name = 'Nhập khẩu Dịch vụ - Nhóm báo cáo' where module_link = 'HIS.Desktop.Plugins.HisImportServiceRetyCat';
update acs_module set icon_link = 'kho.png' where module_link = 'HIS.Desktop.Plugins.HisImportMediStock';
update acs_module set icon_link = 'mau.png' where module_link = 'HIS.Desktop.Plugins.HisImportBloodType';
update acs_module set icon_link = 'thau.png' where module_link = 'HIS.Desktop.Plugins.HisImportBid';
update acs_module set icon_link = 'tai-khoan.png' where module_link = 'HIS.Desktop.Plugins.HisImportAcsUser';
update acs_module set icon_link = 'chi-so.png' where module_link = 'HIS.Desktop.Plugins.HisImportTestIndexRange';
update acs_module set icon_link = 'pttt.png' where module_link = 'HIS.Desktop.Plugins.HisImportPtttMethod';
update acs_module set icon_link = 'hang-san-xuat.png' where module_link = 'HIS.Desktop.Plugins.ImportHisManufacturer';

update acs_module set icon_link = 'doi-tac.png' where module_link = 'HIS.Desktop.Plugins.HisImportSupplier';

update acs_module set icon_link = 'nhan-vien.png' where module_link = 'HIS.Desktop.Plugins.HisImportEmployee';
update acs_module set icon_link = 'anh-xa.png' where module_link = 'HIS.Desktop.Plugins.HisImportTestIndexMap';
update acs_module set icon_link = 'chi-so.png' where module_link = 'HIS.Desktop.Plugins.HisImportTestIndex';
update acs_module set icon_link = 'chi-so.png' where module_link = 'HIS.Desktop.Plugins.HisImportMachineIndex';
update acs_module set icon_link = 'chinh-sach-gia.png' where module_link = 'HIS.Desktop.Plugins.HisImportServicePaty';
update acs_module set icon_link = 'y-te.png' where module_link = 'HIS.Desktop.Plugins.HisImportService';

update acs_module set icon_link = 'vat-tu.png' where module_link = 'HIS.Desktop.Plugins.HisImportMaterialType';
update acs_module set icon_link = 'thuoc.png' where module_link = 'HIS.Desktop.Plugins.HisImportMedicineType';
update acs_module set icon_link = 'giuong-benh.png' where module_link = 'HIS.Desktop.Plugins.HisImportBedRoom';
update acs_module set icon_link = 'kham.png' where module_link = 'HIS.Desktop.Plugins.HisImportExecuteRoom';
update acs_module set icon_link = 'bo-phan.png' where module_link = 'HIS.Desktop.Plugins.ImportDepartment';
update acs_module set icon_link = 'xet-nghiem.png' where module_link = 'HIS.Desktop.Plugins.HisImportMachine';
update acs_module set icon_link = 'kham-suc-khoe.png' where module_link = 'HIS.Desktop.Plugins.HisImportKsk';
update acs_module set icon_link = 'bao-cao.png' where module_link = 'SAR.Desktop.Plugins.SarReportType';
update acs_module set icon_link = 'bao-cao.png' where module_link = 'SAR.Desktop.Plugins.SarReportTemplate';

update acs_module set icon_link = 'cau-hinh.png' where module_link = 'HIS.Desktop.Plugins.SdaConfigApp';
update acs_module set icon_link = 'cau-hinh.png' where module_link = 'HIS.Desktop.Plugins.ConfigAppUser';
update acs_module set icon_link = 'cau-hinh.png' where module_link = 'HIS.Desktop.Plugins.SdaConfigAppUser';