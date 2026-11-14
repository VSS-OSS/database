UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình cho phép TG tối thiểu của những dịch vụ được cấu hình  bắt buộc giữa 2 lần thực hiện liên tiếp trên cùng một bệnh nhân (thời gian khai báo theo từng dịch vụ ở DVKT).'|| CHR(13) || CHR(10) ||
'- 1. Cảnh báo với DV có ĐTTT là BHYT cho phép tự động đổi ĐTTT từ BHYT sang VP' || CHR(13) || CHR(10) ||
'- 2. Cảnh báo với DV có ĐTTT là BHYT' || CHR(13) || CHR(10) ||
'- khác 1, 2: Cảnh báo với tất cả các ĐTTT'
WHERE KEY = 'HIS.Desktop.IsSereServMinDurationAlert';
COMMIT;