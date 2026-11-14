WHENEVER SQLERROR EXIT FAILURE

UPDATE ACS_MODULE SET IS_ACTIVE = 0 WHERE MODULE_LINK = 'HIS.Desktop.Plugins.MedicalStore';

update acs_module set module_name = 'Tạm thu dịch vụ ki-ốt' where module_link = 'HIS.Desktop.Plugins.DepositServiceKiosk';
update acs_module set module_name = 'Thanh toán ki-ốt' where module_link = 'HIS.Desktop.Plugins.TransactionBillKiosk';

COMMIT;
