INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'MOS.HIS_SERVICE_REQ.QR_PAYMENT_FOR_OUT_STOCK_PRES',
'0',
'Tự sinh yêu cầu thanh toán và mã QR cho phần thuốc, vật tư mua ngoài khi lưu đơn tại phòng khám. Áp dụng cho chức năng Kê đơn phòng khám.' || CHR(13) || CHR(10) ||
'1 = Bật: khi lưu đơn có thuốc, vật tư mua ngoài và đã chọn nhà thuốc thì tự sinh yêu cầu thanh toán cho riêng phần hàng đó. Số tiền lấy đúng tổng tiền hiển thị trên màn kê đơn. Mã QR được in trên đơn thuốc để người bệnh quét ngay tại phòng khám. Thanh toán thành công thì hệ thống lập phiếu xuất bán tại nhà thuốc ở trạng thái đã duyệt, nhà thuốc soạn thuốc xong bấm thực xuất.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = Tắt (mặc định), giữ nguyên hành vi hiện tại.' || CHR(13) || CHR(10) ||
'Lưu ý 1: phải bật kèm cấu hình HIS.Desktop.Plugins.AssignPrescription.DrugStoreComboboxOption. Cấu hình đó tắt thì màn kê đơn không gửi thông tin nhà thuốc xuống máy chủ, không sinh được mã QR.' || CHR(13) || CHR(10) ||
'Lưu ý 2: mẫu in đơn thuốc phải có ô mã QR, và phải khai báo thông tin ngân hàng ở nhóm cấu hình HIS.Desktop.Plugins.PaymentQrCode thì mới sinh được ảnh mã QR.' || CHR(13) || CHR(10) ||
'Lưu ý 3: thời hạn mã QR lấy theo cấu hình HIS.EXP_MEST.IN_PRES.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY. Hết hạn thì mã bị hủy, đơn thuốc vẫn còn hiệu lực để người bệnh trả tiền mặt tại quầy.',
'01414', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.QR_PAYMENT_FOR_OUT_STOCK_PRES');
COMMIT;
