UPDATE HIS_CONFIG
SET DESCRIPTION =
'Cấu hình địa chỉ kết nối hệ thống PACS trong trường hợp sử dụng loại kết nối là File. Giá trị cấu hình có dạng:' || CHR(13) || CHR(10) ||
'[{"RoomCode":"XQ1","Ip":"192.168.1.201","User":"HIS","Password":"HIS","SaveFolder":"hispro\\ORDERS","ReadFolder":"hispro\\RESULTS","Is_Ftp":"1","ResultFolder":"report-his"},{"RoomCode":"XQ2","Ip":"192.168.1.201","User":"HIS","Password":"HIS","SaveFolder":"hispro\\ORDERS","ReadFolder":"hispro\\RESULTS","Is_Ftp":"1","ResultFolder":"report-his"}]' || CHR(13) || CHR(10) ||
'Giá trị "Is_Ftp": kết nối qua FTP.' || CHR(13) || CHR(10) ||
'- 1: Có' || CHR(13) || CHR(10) ||
'-  Khác 1: Không.'
WHERE KEY = 'MOS.PACS.FILE_ADDRESS';
COMMIT;