INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.INTRUCTION_TIME_MUST_NOT_GREATER_THAN_FINISH_TIME',
'Không cho phép kết thúc điều trị khi các y lệnh có thời gian chỉ định lớn hơn thời gian kết thúc' || CHR(13) || CHR(10) ||
'1 - Không cho phép' || CHR(13) || CHR(10) ||
'Khác 1 - Có cho phép');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('XML.EXPORT.4210.COLLINEAR.NGAY_TTOAN_OPTION',
'Tùy chọn thời gian thanh toán khi xuất XML thông tuyến' || CHR(13) || CHR(10) ||
'1 - Lấy thời gian thanh toán là thời gian kết thúc điều trị' || CHR(13) || CHR(10) ||
'2 - Lấy thời gian thanh toán là thời gian hiện tại' || CHR(13) || CHR(10) ||
'Khác 1, 2 - Thông tin thời gian thanh toán là thông tin thời gian khóa viện phí.');

COMMIT;