UPDATE HIS_CONFIG SET 
DESCRIPTION ='Cấu hình số lượng ngày tối đa hiển thị 1 trang tại phiếu công khai dịch vụ (Mps000225, Mps000303, Mps000177)'
WHERE KEY = 'HIS.PHIEU_CONG_KHAI_THUOC.DAY_SIZE';

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình chặn thời gian xử lý PT, TT, NS, SA, CDHA, TDCN, GPBL trùng thời gian y lệnh của hồ sơ khác'
|| CHR(13) || CHR(10) || ' - 1: Chặn thời gian xử lý trùng thời gian y lệnh của hồ sơ khác và ngược lại'
|| CHR(13) || CHR(10) || ' - 2: Cảnh báo thời gian xử lý trùng thời gian y lệnh của hồ sơ khác và ngược lại'
|| CHR(13) || CHR(10) || ' - Khác 1, 2: Không kiểm tra.'
WHERE KEY ='MOS.HIS_SERVICE_REQ.ASSIGN_SERVICE_SIMULTANEITY_OPTION';

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình cho phép kiểm tra cùng một bệnh nhân/bác sỹ có tham gia hai PT, TT, CDHA, TDCN, NS, SA, GPBL thực hiện đồng thời.'
|| CHR(13) || CHR(10) || ' - 1: Chặn không cho phép'
|| CHR(13) || CHR(10) || ' - 2: Cảnh báo'
|| CHR(13) || CHR(10) || ' - Khác 1, 2: Không kiểm tra.'
WHERE KEY ='MOS.HIS_SERVICE_REQ.CHECK_SIMULTANEITY_OPTION';

COMMIT;