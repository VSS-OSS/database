update his_config set description = 'Kiểm tra các dịch vụ đã kết thúc hay chưa khi kết thúc điều trị:' || CHR(13) || CHR(10) ||
'1: Không cho kết thúc điều trị và Có hiển thị cảnh báo' || CHR(13) || CHR(10) ||
'2: Không cho kết thúc điều trị và hiển thị cảnh báo đối với diện điều trị nội trú' || CHR(13) || CHR(10) ||
'0: hoặc không khai báo: Không hiển thị'  where key = 'MOS.HIS_TREATMENT.MUST_FINISH_ALL_SERVICES_BEFORE_FINISH_TREATMENT';