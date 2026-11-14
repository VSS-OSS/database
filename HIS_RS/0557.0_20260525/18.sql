UPDATE HIS_CONFIG
SET DESCRIPTION = 
    'Cấu hình lấy phụ thu theo loại bệnh nhân:' || CHR(13) || CHR(10) ||
    '0: Tắt — không dùng phụ thu' || CHR(13) || CHR(10) ||
    '1: Bật — lấy phụ thu theo từng dịch vụ (tra trong DVKT); dịch vụ nào có mặc định thì tự chọn, không có thì bỏ trống' || CHR(13) || CHR(10) ||
    '2: Bật — lấy phụ thu theo bệnh nhân (được thiết lập tại tiếp đón); bắt buộc toàn bộ dịch vụ phải có phụ thu theo bệnh nhân; không cho người dùng sửa lúc chỉ định' || CHR(13) || CHR(10) ||
    '3: Bật — lấy phụ thu theo bệnh nhân (được thiết lập tại tiếp đón); chỉ tự động gán cho loại điều trị phòng khám và cho phép sửa; loại điều trị khác (nội trú, ngoại trú điều trị...) để trống'
WHERE KEY = 'MOS.HIS_SERE_SERV.IS_SET_PRIMARY_PATIENT_TYPE';

COMMIT;