INSERT INTO HIS_EINVOICE_TYPE (
    CREATE_TIME,
    IS_ACTIVE,
    IS_DELETE,
    GROUP_CODE,
    EINVOICE_TYPE_CODE,
    EINVOICE_TYPE_NAME,
    DESCRIPTION
) VALUES (
    TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
    1,
    0,
    NULL,
    '09',
    'VN-INVOICE',
      '<Địa chỉ webservice>' || CHR(10) ||
      'Trong đó <Địa chỉ webservice> là địa chỉ trang api của hệ thống không phải địa chỉ cổng thông tin hóa đơn' || CHR(10) ||
      'VD: https://invoice-mass-api.vnpaytest.vn'
);
commit;