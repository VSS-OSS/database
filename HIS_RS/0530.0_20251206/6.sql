UPDATE HIS_EINVOICE_TYPE
SET DESCRIPTION =
    '<Địa chỉ webservice>|<Tham số tạo hóa đơn>|<api chuyển đổi hóa đơn>|<Tham số in hóa đơn>' || CHR(13) || CHR(10) ||
    'Trong đó' || CHR(13) || CHR(10) ||
    '     <Tham số tạo hóa đơn> có giá trị: 1 - sử dụng 1 api tạo và phát hành hóa đơn điện tử' || CHR(13) || CHR(10) ||
    '     <api chuyển đổi hóa đơn>: Giá trị là api chuyển đổi hóa đơn' || CHR(13) || CHR(10) ||
    '     <Tham số in hóa đơn> có giá trị: 1 - sử dụng hàm chuyển đổi hóa đơn thay cho hàm lấy hóa đơn PDF.' || CHR(13) || CHR(10) ||
    'VD: https://stg.ws.cyberbill.vn/|1||1'
WHERE EINVOICE_TYPE_NAME = 'CYBERBILL';
commit;


