WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_MEDI_STOCK.DONT_PRES_EXPIRED_ITEM', '0', '1: Không cho phép kê thuốc/vật tư hết hạn sử dụng');
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_IMP_MEST.IS_AUTO_RECREATE_INVOICE_AFTER_WITHDRAWING', '0', '1: Tự động hủy hóa đơn cũ và tạo lại hóa đơn mới trong trường hợp thu hồi phiếu xuất bán và phiếu xuất bán đó đã xuất hóa đơn');
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.RESERVED_NUM_ORDER', '', 'Các STT "để dành" ngăn cách nhau bằng dấu phẩy (lưu ý: không chứa khoảng trắng). Hệ thống khi tự sinh STT sẽ không bỏ qua các STT này');