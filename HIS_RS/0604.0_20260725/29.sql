UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Cấu hình cho phép chọn nhiều hình thức thanh toán khi thực hiện giao dịch.' || CHR(13) || CHR(10) ||
    '- 1 : Hiển thị cho chọn danh sách hình thức thanh toán.' || CHR(13) || CHR(10) ||
    '- Khác 1 : Chỉ hiển thị cho chọn 1 hình thức thanh toán.'
WHERE KEY = 'MOS.HIS_TRANSACTION.MULTI_PAYFORM';

COMMIT;
