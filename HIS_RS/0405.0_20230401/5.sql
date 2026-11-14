update his_config
        set value = REPLACE((select NVL(value, default_value)from his_config config where config.key = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG' and config.value LIKE 'VIETEL%'),
    'https://api-vinvoice.viettel.vn/services/einvoiceapplication/api/',
    'https://api-vinvoice.viettel.vn/')
		where key = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG' and value LIKE 'VIETEL%';

UPDATE HIS_EINVOICE_TYPE
  SET VALUE = REPLACE((select VALUE from HIS_EINVOICE_TYPE EinvoiceType where EinvoiceType.EINVOICE_TYPE_CODE = '02'),
    'https://api-vinvoice.viettel.vn/services/einvoiceapplication/api/',
    'https://api-vinvoice.viettel.vn/')
    where einvoice_type_code = '02';
