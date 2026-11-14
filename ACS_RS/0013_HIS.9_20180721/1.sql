update acs_module set IS_ANONYMOUS = 1 where module_link = 'HIS.Desktop.Plugins.SecondaryIcd';
update acs_module set IS_ANONYMOUS = 1 where module_link = 'SAR.Desktop.Plugins.SarPrintList';
update acs_module set module_name = 'Cơ sở y tế' where module_link = 'HIS.Desktop.Plugins.HisMediOrg';
update acs_module set module_name = 'Gói chính sách giá' where module_link = 'HIS.Desktop.Plugins.HisPricePolicy';

insert into acs_application (APPLICATION_CODE,APPLICATION_NAME) values ('BTY','Báo cáo thống kê y tế');