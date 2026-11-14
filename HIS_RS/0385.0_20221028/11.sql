UPDATE HIS_CONFIG SET DESCRIPTION = 
'Khai báo cấu thông báo gọi bệnh nhân tại phòng xử lý. ' || CHR(13) || CHR(10)||
'Giá trị khai báo theo dạng “Mời bệnh nhân có số thứ tự <#NUM_ORDER;> đến <#ROOM_NAME;>”' || CHR(13) || CHR(10)||
'Trong đó: “Mời bệnh nhân có số thứ tự”,  “đến” là các câu đọc do người dùng tự điền.' || CHR(13) || CHR(10)||
'<#NUM_ORDER;>, <#ROOM_NAME;> là các key chứa giá trị do phần mềm cung cấp.' || CHR(13) || CHR(10)||
'Các key bao gồm:' || CHR(13) || CHR(10)||
'- Tên phòng : <#ROOM_NAME;>' || CHR(13) || CHR(10)||
'- Địa chỉ phòng: <#ROOM_ADDRESS;>' || CHR(13) || CHR(10)||
'- Tên bệnh nhân: <#PATIENT_NAME;>' || CHR(13) || CHR(10)||
'- Năm sinh: <#YOB;>' || CHR(13) || CHR(10)||
'- Số thứ tự: <#NUM_ORDER;>' || CHR(13) || CHR(10)||
'- Số thứ tự theo dạng chữ: <#NUM_ORDER_STR;>' || CHR(13) || CHR(10)||
'- Năm sinh theo dạng chữ: <#YOB_STR;>'
where KEY = 'HIS.EXECUTE_ROOM.CALL_PATIENT_FORMAT';