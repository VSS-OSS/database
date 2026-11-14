UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình cấu trúc gọi bệnh nhân tại phòng xử lý:' || CHR(13) || CHR(10) ||
'1: Gọi theo Tên bệnh nhân và Số thứ tự ' || CHR(13) || CHR(10) ||
'2: Gọi theo Tên bệnh nhân và Năm sinh ' || CHR(13) || CHR(10) ||
'3: Gọi theo Tên bệnh nhân, Số thứ tự và Năm sinh' WHERE KEY = 'HIS.EXECUTE_ROOM.CALL_PATIENT_FORMAT';

commit;