INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TransactionDeposit.DepositReqDiffAmountAsNormalDeposit', '',
'Màn Tạm ứng: khi tìm theo mã yêu cầu tạm ứng mà số tiền thu khác số tiền yêu cầu thì lưu thành tạm ứng thường (không gắn yêu cầu, yêu cầu giữ trạng	 thái chưa tạm ứng, số tiền yêu cầu không đổi), không hỏi xác nhận.' || CHR(13) || CHR(10) ||
'1: Bật. Khác 1 hoặc không khai báo: Tắt (số tiền phải bằng số tiền yêu cầu, khác thì báo lỗi MOS012 như hiện tại). Số tiền lớn hơn số yêu cầu vẫn báo lỗi.', '01475', 'HIS.Desktop.Plugins.TransactionDeposit'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransactionDeposit.DepositReqDiffAmountAsNormalDeposit');