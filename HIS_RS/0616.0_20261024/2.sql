INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.FILL_SUBCLINICAL_RESULT_BY_APPROVER_WHEN_RECEIVING_TEST_RESULT', '0',
'Khi nhận kết quả xét nghiệm từ LIS: nếu LIS chỉ gửi người duyệt kết quả ở cấp phiếu mà không gửi người thực hiện/đọc kết quả theo từng chỉ số, phần mềm lấy người duyệt kết quả điền làm người trả kết quả cho mọi dịch vụ trên phiếu chưa có người trả kết quả theo dòng, áp dụng cả kết quả vi sinh/kháng sinh đồ. Dịch vụ nào LIS có gửi người theo chỉ số thì giữ nguyên. Người thực hiện phiếu không thay đổi.' || CHR(13) || CHR(10) ||
'Dùng khi chỉ tiêu Mã bác sĩ đọc kết quả (MA_BS_DOC_KQ) của XML4 đang lấy nhầm người thực hiện vì LIS không gửi người đọc theo từng chỉ số. Để XML4 lấy được người trả kết quả, khoá HIS.QD_130_BYT.XML4.MA_BS_DOC_KQ_OPTION phải để trống hoặc bằng 2.' || CHR(13) || CHR(10) ||
'1 = bật; khác 1 hoặc để trống = tắt (mặc định). Chỉ áp dụng cho kết quả nhận qua API UpdateResult của LIS; không áp dụng kết nối Roche hay trả kết quả bằng tay. Đổi giá trị xong cần nạp lại cấu hình máy chủ.','01478',''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.FILL_SUBCLINICAL_RESULT_BY_APPROVER_WHEN_RECEIVING_TEST_RESULT');
COMMIT;
