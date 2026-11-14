INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_EXP_MEST.IS_AUTO_CANCEL_TRANSACTION_IN_CASE_OF_UNEXPORT_SALE', '0', 'Cấu hình cho phép tự động hủy giao dịch thanh toán khi hủy thực xuất phiếu xuất bán' || CHR(13) || CHR(10) ||
'0: Không tự động '|| CHR(13) || CHR(10) ||
'1: Tự động hủy giao dịch thanh toán tương ứng với phiếu xuất bán', 'HIS.Desktop.Plugins.HisExportMestMedicine');

commit;