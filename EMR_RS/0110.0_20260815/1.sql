INSERT INTO EMR_RS.EMR_CONFIG
(ID, KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, GROUP_CODE,
IS_ACTIVE, IS_DELETE, CREATE_TIME, CREATOR, APP_CREATOR)
SELECT EMR_RS.EMR_CONFIG_SEQ.NEXTVAL,
'EMR.EMR_SIGN.FINGERPRINT_SIZE_OPTION',
NULL,
'rs:1.3|fill:1.3|ov:1',
'Cấu hình kích thước và vị trí ảnh chữ ký vân tay của bệnh nhân/người nhà. Ví dụ: rs:1.3|fill:1.3|ov:1' || CHR(13) || CHR(10) ||
'Không khai báo cấu hình thì ảnh vân tay không được phóng to và không tự dịch vị trí.' || CHR(13) || CHR(10) ||
'rs - Hệ số phóng to ảnh với văn bản mà ảnh chữ ký do server vẽ khi ký (phóng theo khung ký nên cỡ chữ chữ ký cũng to lên theo). Mặc định 1: không phóng to.' || CHR(13) || CHR(10) ||
'fill - Hệ số phóng to ảnh với văn bản mà ảnh chữ ký do phần mềm tự vẽ khi hiển thị/in. Mặc định 1: ảnh vân tay to bằng ảnh chữ ký thường.' || CHR(13) || CHR(10) ||
'ov - Đặt 1: nếu ảnh vân tay đè lên nội dung văn bản thì tự tụt ảnh xuống dưới phần nội dung bị che, dòng chữ ký đi theo nằm ngay dưới ảnh. Mặc định 0: không tự dịch.' || CHR(13) || CHR(10) ||
'rs và fill nhận giá trị từ 0.5 đến 3. Đổi cấu hình cần khởi động lại phần mềm.',
'EMR_SIGN',
1,
0,
TO_NUMBER(TO_CHAR(SYSDATE, 'yyyymmddhh24miss')),
'admin',
'SQL'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_RS.EMR_CONFIG
WHERE KEY = 'EMR.EMR_SIGN.FINGERPRINT_SIZE_OPTION');

COMMIT;