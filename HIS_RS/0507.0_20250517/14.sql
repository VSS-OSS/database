UPDATE HIS_CONFIG SET DESCRIPTION = 
'Có tự động tạo đơn tổng hợp khám hay không:  '|| CHR(13) || CHR(10) ||
'- 1: Có tự động.' || CHR(13) || CHR(10) ||
'- 0: không tự động'|| CHR(13) || CHR(10) ||
'- 2: Tự động tổng hợp đơn phòng khám sau khi kết thúc điều trị. Trường hợp đã có đơn tổng hợp mà phát sinh đơn phòng khám mới thì sẽ tổng hợp vào đơn đã tổng hợp trước đó'
WHERE KEY = 'HIS_EXP_MEST.EXP_MEST_TYPE.THPK.AUTO_CREATE_AGGR_EXAM_EXP_MEST';
COMMIT;