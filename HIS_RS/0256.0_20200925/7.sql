INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) 
VALUES ('MOS.HIS_TRANSACTION.IS_USING_PAYLATER', '0', ('Cấu hình có sử dụng cơ chế "pay-later" khi thực hiện thanh toán hay không.'
|| CHR(13) || CHR(10) ||
'- 1: Có sử dụng. Khi thực hiện thanh toán sử dụng thẻ KCB thông minh. Nếu số dư trong tài khoản thẻ không đủ, hệ thống cho phép ghi nhận "yêu cầu thanh toán" và tự động thực hiện lại giao dịch ngay sau khi tài khoản đủ số dư.'
|| CHR(13) || CHR(10) ||
'- 0: Không sử dụng'
), 'HIS.Desktop.Plugins.TransactionBillTwoInOne,HIS.Desktop.Plugins.TransactionBill');


INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) 
VALUES ('MOS.HIS_SERVICE_REQ.MEDICINE_DEBATE_OPTION', '0', ('Cấu hình xử lý khi người dùng kê đơn có thuốc (hoạt chất) dấu sao.'
|| CHR(13) || CHR(10) ||
'- 1: Nếu kê thuốc dấu sao, sẽ cảnh báo và chặn nếu khoa chỉ định chưa có biên bản hội chẩn tương ứng với thuốc đó.'
|| CHR(13) || CHR(10) ||
'- 2: Nêu kê thuốc có chứa hoạt chất dấu sao, sẽ cảnh báo và chặn nếu khoa chỉ định chưa có biên bản hội chẩn tương ứng với hoạt chất đó'
|| CHR(13) || CHR(10) ||
'- Khác: Không xử lý'
), 'HIS.Desktop.Plugins.AssignPrescriptionPK');

commit;