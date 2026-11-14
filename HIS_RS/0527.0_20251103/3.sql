UPDATE HIS_CONFIG SET DESCRIPTION = '1: Tự động tạo phiếu xuất bán cho thuốc vật tư mua ngoài khi kê đơn phòng khám' || CHR(13) || CHR(10) ||
'2: Tự động tạo phiếu xuất bán cho thuốc vật tư mua ngoài khi kê đơn phòng khám và kê đơn buồng bệnh' || CHR(13) || CHR(10) ||
'0: Không tự động'
WHERE  KEY = 'MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST';
COMMIT;