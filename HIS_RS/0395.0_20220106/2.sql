INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE,MODULE_LINKS ) SELECT 
'HIS.HIS_TRANSACTION.TRANSACTION_CANCEL.ALLOW_WHEN_REQUEST',
'Chỉ được phép hủy giao dịch khi có yêu cầu hủy:' || CHR(13) || CHR(10) ||
'- 1: Bắt buộc' || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc'
,'01026', 'HIS.Desktop.Plugins.TransactionCancel,HIS.Desktop.Plugins.AggrHospitalFees,HIS.Desktop.Plugins.TransactionList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.HIS_TRANSACTION.TRANSACTION_CANCEL.ALLOW_WHEN_REQUEST');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn có được hủy giao dịch của người khác hay không.' || CHR(13) || CHR(10) || 
'- 1: Có.'|| CHR(13) || CHR(10) || 
'- 0: Không.'|| CHR(13) || CHR(10) || 
'- 2: Không và chỉ được phép hủy/hoàn hủy giao dịch trong ngày. Với nhân viên là Admin mới được hủy. Hoặc được phân quyền theo ngày mới được phép hủy của ngày trước đó.' || CHR(13) || CHR(10) ||
'- 3: Hủy giao dịch theo phân quyền nút' || CHR(13) || CHR(10) ||
'- Mặc định 0.'
WHERE KEY = 'HIS.HIS_TRANSACTION.TRANSACTION_CANCEL.ALLOW_OTHER_LOGINNAME';