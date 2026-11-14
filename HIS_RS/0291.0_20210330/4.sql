UPDATE HIS_CONFIG SET DESCRIPTION = ( 'Tùy chọn tách đơn thuốc theo các nhóm khi thực hiện kê đơn'|| CHR(13) || CHR(10) ||
'- 1: Tách ra các nhóm: "Đơn thuốc gây nghiện", "Đơn thuốc hướng thần", "Đơn sản phẩm hỗ trợ" (bao gồm vật tư và thực phẩm chức năng), "Đơn thuốc thường" (các loại thuốc còn lại)' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Tách ra các nhóm: "Đơn thuốc gây nghiện", "Đơn thuốc hướng thần", "Đơn sản phẩm hỗ trợ" (chứa thực phẩm chức năng), "Đơn thuốc thường" (bao gồm vật tư và các loại thuốc còn lại)' || CHR(13) || CHR(10) ||
'- Khác: Không tách.')
WHERE KEY = 'MOS.HIS_SERVICE_REQ.SPLIT_PRES_BY_GROUP_OPTION';


UPDATE HIS_CONFIG SET DESCRIPTION = ( 'Tùy chọn chặn xử lý y lệnh đối với các hồ sơ BHYT không phải nội trú:'|| CHR(13) || CHR(10) ||
'- 1: Không chặn nếu hồ sơ là BHYT' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Không chặn nếu y lệnh có các dịch vụ đều chỉ định đối tượng thanh toán là BHYT và có số tiền BHYT đồng chi trả lớn hơn 0' || CHR(13) || CHR(10) ||
'- Khác: Luôn check chặn')
WHERE KEY = 'MOS.HIS_SERVICE_REQ.NOT_REQUIRE_FEE_FOR_BHYT';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.TempalteSymbol.SplitDetail', null, 'Cấu hình khai báo danh sách các mẫu số, ký hiệu sẽ hiển thị chi tiết dịch vụ khi tạo hóa đơn điện tử.'|| CHR(13) || CHR(10) ||
'Các bộ mẫu số, ký hiệu sẽ phân cách nhau bởi dấu gạch đứng (|)' || CHR(13) || CHR(10) ||
'Một bộ mẫu số, ký hiệu có dạng <mẫu số>-<ký hiệu>'|| CHR(13) || CHR(10) ||
'VD: 01GTKT0/001-AB/16E|01GTKT0/001-BM/18E|02GTTT0/001-AB/20E'
, ',HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.EInvoiceCreate,HIS.Desktop.Plugins.ElectronicBillTotal,HIS.Desktop.Plugins.TransactionList');


COMMIT;