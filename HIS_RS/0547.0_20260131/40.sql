UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 0: Tự động chuyển trạng thái về "Hoàn thành" khi trả đủ kểt quả của các dịch vụ trong y lệnh'|| CHR(13) || CHR(10) ||
'- 1: Không tự động chuyển trạng thái về "Hoàn thành"' || CHR(13) || CHR(10) ||
'- 2: Tự động chuyển trạng thái về "Hoàn thành" (trường hợp này cả trả từng phần hay trả đủ kểt quả của các dịch vụ trong y lệnh đều tự động cập nhật hoành thành )'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.DO_NOT_FINISH_TEST_SERVICE_REQ_WHEN_RECEIVING_RESULT';
COMMIT;
