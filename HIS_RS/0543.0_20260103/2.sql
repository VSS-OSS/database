UPDATE HIS_EINVOICE_TYPE
SET DESCRIPTION =
    'Format giá trị cấu hình: <Địa chỉ Webservice>|<Serial chứng thư số>|<Loại hóa đơn>' || CHR(13) || CHR(10) ||
    '<Địa chỉ Webservice>: Địa chỉ server hóa đơn điện tử.' || CHR(13) || CHR(10) ||
    '<Serial chứng thư số>: serial chứng thư phục vụ ký phát hành được thiết lập trên cổng hóa đơn điện tử' || CHR(13) || CHR(10) ||
    '<Loại hóa đơn>: 1 - tạo hóa đơn nháp; khác 1 - tạo và phát hành hóa đơn'
WHERE EINVOICE_TYPE_NAME = 'MOBIFONE';

COMMIT;


