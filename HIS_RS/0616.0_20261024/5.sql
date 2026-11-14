INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.NOT_UPDATE_EXECUTE_LOGINNAME_WHEN_RESULTING_SUBCLINICAL', '0',
'Giữ nguyên người thực hiện y lệnh của phiếu cận lâm sàng (chẩn đoán hình ảnh, siêu âm, nội soi, thăm dò chức năng, giải phẫu bệnh, xét nghiệm) là người bấm "Bắt đầu xử lý". Khi bật, thao tác Lưu kết quả và Kết thúc phiếu của người khác (ví dụ bác sĩ nhập Kết luận) chỉ cập nhật người trả kết quả, không ghi đè người thực hiện. Phiếu chưa có người thực hiện thì vẫn ghi người lưu hoặc người kết thúc như cũ.' || CHR(13) || CHR(10) ||
'Dùng khi điều dưỡng, kỹ thuật viên thực hiện và nhập kết quả, bác sĩ đọc và kết luận; cần XML3 có người thực hiện là điều dưỡng và XML4 lấy bác sĩ đọc kết quả. Để XML4 lấy người trả kết quả cho dòng thăm dò chức năng, chẩn đoán hình ảnh, khoá HIS.QD_130_BYT.XML4.MA_BS_DOC_KQ_OPTION phải để trống. Để điều dưỡng lưu được khi chưa có Kết luận, khoá HIS.Desktop.Plugins.ServiceExecute.IsRequiredConclude phải khác 1.' || CHR(13) || CHR(10) ||
'1 = bật; khác 1 hoặc để trống = tắt (mặc định). Máy chủ đọc; đổi giá trị xong cần nạp lại cấu hình máy chủ. Không ảnh hưởng phiếu khám bệnh.', '01483', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.NOT_UPDATE_EXECUTE_LOGINNAME_WHEN_RESULTING_SUBCLINICAL');
COMMIT;
