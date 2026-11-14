INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_EXP_MEST.DO_NOT_ALLOW_MOBA_HAS_TRANSACTION_SALE_EXP_MEST','',
'Có cho phép tạo thu hồi đơn xuất bán khi đã tạo giao dịch thanh toán hay không'|| CHR(13) || CHR(10) ||
'- 1: Không cho phép' || CHR(13) || CHR(10) ||
'- Khác 1: Cho phép',
'HIS.Desktop.Plugins.HisExportMestMedicine');