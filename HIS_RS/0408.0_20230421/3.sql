UPDATE HIS_EINVOICE_TYPE
  SET VALUE = REPLACE(VALUE,
    'https://api-vinvoice.viettel.vn/services/einvoiceapplication/api',
    'https://api-vinvoice.viettel.vn');