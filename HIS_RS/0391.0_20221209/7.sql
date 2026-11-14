INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.EPAYMENT.CASHIER_ROOM_PAYMENT_OPTION', '1', 
'Thiết lập tùy chọn thanh toán điện tử sử dụng Một thẻ quốc gia tại phòng thu ngân'|| CHR(13) || CHR(10) ||
'- 1: Cho phép giao dịch nếu chọn sử dụng hình thức là "Một thẻ quốc gia". Người dùng cần quẹt thẻ lên thiết bị thanh toán để thực hiện giao dịch. Khi hủy giao dịch, phần mềm tự động thực hiện giao dịch hủy trên hệ thống thẻ.' || CHR(13) || CHR(10) ||
'- 2: Cho phép giao dịch nếu chọn sử dụng hình thức là "Một thẻ quốc gia". Người dùng nhập 4 số cuối của số thẻ ngân hàng thay vì quẹt thẻ lên thiết bị thanh toán. Không hỗ trợ hủy giao dịch qua hệ thống thẻ (người dùng chủ động hoàn tiền cho bệnh nhân bằng tiền mặt hoặc qua các hình thức khác', '01017',  'HIS.Desktop.Plugins.DepositService' || CHR(13) || CHR(10) ||
'- Khác: Không hỗ trợ giao dịch với hình thức "Một thẻ quốc gia"'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.EPAYMENT.CASHIER_ROOM_PAYMENT_OPTION');