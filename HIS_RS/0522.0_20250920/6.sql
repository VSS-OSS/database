UPDATE HIS_EINVOICE_TYPE T
SET T.DESCRIPTION = '<Địa chỉ webservice>|<Tham số tạo hóa đơn>' || CHR(13) || CHR(10) ||
'Trong đó <Tham số tạo hóa đơn> có giá trị:' || CHR(13) || CHR(10) ||
'    1 - sử dụng 1 api tạo và phát hành hóa đơn điện tử' || CHR(13) || CHR(10) ||
'VD: https://stg.ws.cyberbill.vn/|1'
WHERE T.EINVOICE_TYPE_NAME = 'CYBERBILL';
commit;