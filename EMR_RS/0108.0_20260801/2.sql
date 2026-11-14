update emr_config
set description = 
'Sử dụng thiết bị xác thực ký' || CHR(13) || CHR(10) ||
'1: Sử dụng bảng ký'|| CHR(13) || CHR(10) ||
'2: Sử dụng vân tay'|| CHR(13) || CHR(10) ||
'3: Sử dụng cả 2'
where key = 'EMR.EMR_SIGN.CONNECT_DEVICE_TYPE_OPTION';