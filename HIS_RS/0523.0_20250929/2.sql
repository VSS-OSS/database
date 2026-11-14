UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Tự động cập nhật công khám xử trí ra viện là công khám chính'|| CHR(13) || CHR(10) ||
'- 2: Tự động cập nhật công khám xử trí đầu tiên là công khám chính' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không tự động cập nhật'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.AUTO_SET_MAIN_EXAM_WHICH_FINISH';
COMMIT;
