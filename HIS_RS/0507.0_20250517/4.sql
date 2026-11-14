UPDATE HIS_CONFIG SET DESCRIPTION = 'Kiểm tra các dịch vụ đã kết thúc hay chưa khi kết thúc điều trị:'|| CHR(13) || CHR(10) ||
'1: Không cho kết thúc điều trị và Có hiển thị cảnh báo với các dịch vụ cận lâm sàng' || CHR(13) || CHR(10) ||
'2: Không cho kết thúc điều trị và hiển thị cảnh báo đối với diện điều trị nội trú. Bao gồm các dịch vụ cận lâm sàng' || CHR(13) || CHR(10) ||
'3: Không cho kết thúc điều trị và Có hiển thị cảnh báo với các dịch vụ cận lâm sàng và đơn máu' || CHR(13) || CHR(10) ||
'4: Không cho kết thúc điều trị và Có hiển thị cảnh báo với các dịch vụ cận lâm sàng đối tượng thanh toán bhyt' || CHR(13) || CHR(10) ||
'0: hoặc không khai báo: Không hiển thị'
WHERE KEY = 'MOS.HIS_TREATMENT.MUST_FINISH_ALL_SERVICES_BEFORE_FINISH_TREATMENT';
COMMIT;