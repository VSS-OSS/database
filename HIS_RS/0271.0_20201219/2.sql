
INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('MOS.PACS.FILE_ADDRESS', ('Cấu hình địa chỉ kết nối hệ thống PACS trong trường hợp sử dụng loại kết nối là File. Giá trị cấu hình có dạng:' || CHR(13) || CHR(10) || '[{"RoomCode":"XQ1","Ip":"192.168.1.201","User":"HIS","Password":"HIS","SaveFolder":"hispro\\ORDERS","ReadFolder":"hispro\\RESULTS"},{"RoomCode":"XQ2","Ip":"192.168.1.201","User":"HIS","Password":"HIS","SaveFolder":"hispro\\ORDERS","ReadFolder":"hispro\\RESULTS"}]'));

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.PACS.CONNECTION_TYPE', '1', ('Cấu hình loại hình kết nối khi tích hợp PACS.'|| CHR(13) || CHR(10) || 
'- 1: TCP/IP '|| CHR(13) || CHR(10) || 
'- 2: File'));

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('MOS.EHR.XML_4210_FOLDER_PATH', 'Thư mục tự động xuất và lưu file XML4210 phục vụ đẩy lên cổng EHR. Thư mục này sẽ được đặt trong thư mục Upload/MOS của FSS');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.SMS.SUBCLINICAL_RESULT_NOTIFY.RESULTING_MESSAGE_FORMAT', '', ('Khai báo định dạng nội dung tin nhắn thông báo đã có đủ kết quả CLS đến bệnh nhân. Hệ thống hỗ trợ các key sau:'
|| CHR(13) || CHR(10) ||
' - <#PATIENT_NAME;>: Họ tên bệnh nhân'
|| CHR(13) || CHR(10) ||
' - <#AGE;>: Tuổi bệnh nhân'
|| CHR(13) || CHR(10) ||
' - <#SERVICE_REQ_TYPE_NAME;>: Tên loại y lệnh'
|| CHR(13) || CHR(10) ||
' - <#RESULTING_ORDER;>: STT chờ đọc kết quả'
|| CHR(13) || CHR(10) ||
' - <#EXECUTE_ROOM_NAME;>: Phòng khám'
|| CHR(13) || CHR(10)
|| CHR(13) || CHR(10) ||
' Ví dụ có thể khai báo như sau: '
|| CHR(13) || CHR(10) ||
'"Thong Bao: Benh nhan <#PATIENT_NAME;> <#AGE;> da co du ket qua CLS. Vui long quay lai phong kham <#EXECUTE_ROOM_NAME;> de bac si doc ket qua. STT cho doc ket qua la: <#RESULTING_ORDER;>"'
|| CHR(13) || CHR(10)
|| CHR(13) || CHR(10) ||
'Lưu ý: Định dạng tin nhắn này cần đăng ký với nhà mạng'), null);

COMMIT;