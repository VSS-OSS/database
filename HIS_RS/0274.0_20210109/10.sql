INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.DESKTOP.TRANSACTION_LIST.SHOW_TRANS_OF_OTHER_OPTION', 'Tùy chọn có được thấy giao dịch của người khác hay không.'|| CHR(13) || CHR(10) || 
'- 1: Có.'|| CHR(13) || CHR(10) || 
'- 0: Không. Chỉ nhân viên là Admin mới được xem.'|| CHR(13) || CHR(10) || 
'- Mặc định 1','1', 'HIS.Desktop.Plugins.TransactionList');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.DESKTOP.TRANSACTION_LIST.UNCANCEL_OPTION', 'Tùy chọn phân quyền hoàn hủy giao dịch.'|| CHR(13) || CHR(10) || 
'- 1: Hoàn hủy theo phần quyền nút.'|| CHR(13) || CHR(10) || 
'- 2: Hoàn hủy theo người tạo và ngày (Ngày hiện tại hoặc ngày trước đó được phân quyền). Với nhân viên admin thì cho phép hoàn hủy.'|| CHR(13) || CHR(10) || 
'- Mặc định 1.','1', 'HIS.Desktop.Plugins.TransactionList');


UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn có được hủy giao dịch của người khác hay không.' || CHR(13) || CHR(10) || 
'- 1: Có.'|| CHR(13) || CHR(10) || 
'- 0: Không.'|| CHR(13) || CHR(10) || 
'- 2: Không và chỉ được phép hủy/hoàn hủy giao dịch trong ngày. Với nhân viên là Admin mới được hủy. Hoặc được phân quyền theo ngày mới được phép hủy của ngày trước đó.'|| CHR(13) || CHR(10) || 
'- Mặc định 0.'
WHERE KEY = 'HIS.HIS_TRANSACTION.TRANSACTION_CANCEL.ALLOW_OTHER_LOGINNAME' ;


COMMIT;