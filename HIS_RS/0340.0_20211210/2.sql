--Vien Tim neu chay bi bao loi da ton tai thi cung khong sao ca

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.LIS.ROCHE.MESSAGE_FORMAT.TYPE', '1', 
'Cấu hình chuẩn gói tin khi tích hợp với Roche' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: ASTM' || CHR(13) || CHR(10) ||
'- 2: HL7' || CHR(13) || CHR(10) ||
'- 3: Song song cả HL7 và ASTM' || CHR(13) || CHR(10));

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('MOS.LIS.ROCHE.ADDRESS.FILE_HL7',
'Cấu hình địa chỉ kết nối hệ thống Roche trong trường hợp sử dụng loại kết nối là File và chuẩn gói tin là HL7. Giá trị cấu hình có dạng:' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'[{"RoomCode":"XN1","Ip":"192.168.1.201","User":"HIS","Password":"HIS","SaveFolder":"hispro\ORDERS","ReadFolder":"hispro\RESULTS"},{"RoomCode":"XN2","Ip":"192.168.1.201","User":"HIS","Password":"HIS","SaveFolder":"hispro\ORDERS","ReadFolder":"hispro\RESULTS"}]');

COMMIT;