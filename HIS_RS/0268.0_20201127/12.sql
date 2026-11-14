WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình mẫu chi tiết gửi hóa đơn điện tử:' || CHR(13) || CHR(10) ||
'1: Hồ sơ viện phí không phải diện khám sẽ hiển thị 1 dòng "Thu viện phí nhân dân". Hồi sơ viện phí diện khám sẽ hiển thị chi tiết dịch vụ. Hồ sơ bhyt hiển thị % BHYT và tổng hợp các loại dịch vụ không thanh toán bhyt.' || CHR(13) || CHR(10) ||
'2: chỉ hiển thị 1 dòng V/P.' || CHR(13) || CHR(10) ||
'3: chỉ hiển thị 1 dòng THANH TOÁN VIỆN PHÍ.' || CHR(13) || CHR(10) ||
'4: hiển thị chi tiết các dịch vụ được thanh toán.' || CHR(13) || CHR(10) ||
'5: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng. Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'6:dữ liệu dịch vụ chỉ thể hiện thành 6 dòng với tên là nhóm dịch vụ.' || CHR(13) || CHR(10) ||
'+ Khám bệnh: Khám bệnh' || CHR(13) || CHR(10) ||
'+ Cận lâm sàng: Xét nghiệm, chẩn đoán hình ảnh, thăm dò chức năng, nội soi, siêu âm, giải phẫu bệnh.' || CHR(13) || CHR(10) ||
'+ Phẫu thuật thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng' || CHR(13) || CHR(10) ||
'+ GIường bệnh: Giường' || CHR(13) || CHR(10) ||
'+ THuốc, VTYT: thuốc, dịch truyền, VTYT, máu và chế phẩm máu.' || CHR(13) || CHR(10) ||
'+ Dịch vụ khác: Suất ăn, dịch vụ khá' || CHR(13) || CHR(10) ||
'+ Phẫu thuật thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng' || CHR(13) || CHR(10) ||
'+ Đối với thanh toán khác sẽ hiển thị chi tiết dịch vụ' || CHR(13) || CHR(10) ||
'7: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng tổng tiền bệnh nhân cùng chi trả.' || CHR(13) || CHR(10) ||
'+ Các dịch vụ có đối tượng thanh toán BHYT và có tiền bệnh nhân tự trả sẽ hiển thị chi tiết theo phần tiền bệnh nhân tự trả(tiền bn cùng chi trả cộng vào dòng gộp trên)' || CHR(13) || CHR(10) ||
'+ Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'Mặc định là 1.'
WHERE
KEY ='HIS.Desktop.Plugins.Library.ElectronicBill.Template';

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.MASTER_ADDRESS', '', 'Địa chỉ của MOS "master" trong trường hợp triển khai load balancing cho MOS');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.SLAVE_ADDRESSES', '', ('Địa chỉ của các MOS "slave" trong trường hợp triển khai load balancing cho MOS'
|| CHR(13) || CHR(10) ||
'Các địa chỉ ngăn cách bởi dấy phẩy ","'));

COMMIT;