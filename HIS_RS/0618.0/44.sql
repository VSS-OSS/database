INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML3176.AMENDED_OPTION', '',
'Áp dụng chuẩn dữ liệu đầu ra QĐ 3176 sửa đổi khi xuất/gửi XML ở chế độ XML 3176.' || CHR(13) || CHR(10) ||
'1: Xuất theo chuẩn sửa đổi: XML1 thêm MA_BENH_KHAC, T_BNCCT_LK, bỏ MAHUYEN_CU_TRU, T_THUOC, T_VTYT, MA_LOAI_KCB/MA_DOITUONG_KCB/MA_KHOA nhiều mã; MA_TTDV theo giấy phép hành nghề/CCCD; XML7 thêm NGAY_VAO_NOI_TRU; công thức tiền mới ở XML2, XML3 và trần 6 tháng lương cơ sở ở XML1; các trường "để null" ở XML6, 9, 12, 13, 14; Check-in ghi tất cả thẻ BHYT của hồ sơ. Chỉ bật khi cổng BHXH đã nhận cấu trúc mới.' || CHR(13) || CHR(10) ||
'Khác 1 (mặc định): chế độ XML 3176 xuất như trước bản 2.424 (cổng BHXH đang kiểm theo cấu trúc này). Chế độ XML 130 không bị ảnh hưởng.', '01522', 'HIS.Desktop.Plugins.ExportXmlQD130,HIS.Desktop.Plugins.TreatmentList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML3176.AMENDED_OPTION');

COMMIT;
