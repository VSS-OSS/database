
UPDATE HIS_CONFIG SET
description =
  TO_CLOB(NVL(description, ''))
  || CHR(13) || CHR(10) || '3: Không tự động tạo phiếu xuất bán, chỉ trừ (giữ chỗ) khả dụng tại nhà thuốc khi kê đơn phòng khám thuốc - vật tư mua ngoài có chọn nhà thuốc.'
  || CHR(13) || CHR(10) || '- Áp dụng cho kê đơn phòng khám (không áp dụng kê đơn buồng bệnh, đơn tủ trực, thuốc - vật tư ngoài viện, đơn không chọn nhà thuốc).'
  || CHR(13) || CHR(10) || '- Khi lưu đơn: trừ khả dụng nhà thuốc theo số lượng kê, tồn kho không đổi; không đủ khả dụng thì không cho lưu.'
  || CHR(13) || CHR(10) || '- Nhà thuốc xác nhận đơn (lưu phiếu xuất bán theo đơn): giải phóng phần giữ chỗ, khả dụng trừ theo số lượng thực bán; trạng thái y lệnh cập nhật theo phiếu xuất bán.'
  || CHR(13) || CHR(10) || '- Giải phóng giữ chỗ khi xóa đơn, sửa giảm/bỏ thuốc, hoặc tích "Không lấy" trên phiếu xuất bán. Không giải phóng khi khóa hồ sơ, không giải phóng theo thời gian.'
  || CHR(13) || CHR(10) || '- Đã có phiếu xuất bán theo đơn thì không cho sửa đơn.'
  || CHR(13) || CHR(10) || '- Yêu cầu bật HIS.Desktop.Plugins.AssignPrescription.DrugStoreComboboxOption = 1 để màn kê đơn gửi nhà thuốc.'
WHERE key = 'MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST'
  AND (description IS NULL OR description NOT LIKE '%3: Không tự động tạo phiếu xuất bán%');
COMMIT;