INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, BRANCH_ID) SELECT 'MOS.HIS_SERVICE_REQ.DO_NOT_FINISH_TEST_SERVICE_REQ_WHEN_RECEIVING_RESULT', '0', ('Cấu hình không tự động chuyển trạng thái của phiếu chỉ định xét nghiệm sang trạng thái "Hoàn thành" khi nhận được kết quả trả về từ hệ thống LIS.' || CHR(13) || CHR(10) ||
'1: Không tự động chuyển trạng thái về "Hoàn thành"' || CHR(13) || CHR(10) ||
'0: Tự động chuyển trạng thái về "Hoàn thành"' || CHR(13) || CHR(10)
), ID FROM HIS_BRANCH;

COMMIT;
