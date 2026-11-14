
UPDATE HIS_CONFIG SET
description =
  TO_CLOB(NVL(description, ''))
  || CHR(13) || CHR(10) || '3: Không tự động tạo phiếu xuất bán, chỉ trừ (giữ chỗ) khả dụng tại nhà thuốc khi kê đơn phòng khám thuốc - vật tư mua ngoài có chọn nhà thuốc.'
WHERE key = 'MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST'
  AND (description IS NULL OR description NOT LIKE '%3: Không tự động tạo phiếu xuất bán%');
COMMIT;