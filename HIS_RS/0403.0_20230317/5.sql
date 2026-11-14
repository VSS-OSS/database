UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Bắt buộc nhập Tỉnh, Huyện, Xã khi tiếp đón' || CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập Tỉnh, Huyện' || CHR(13) || CHR(10) ||
'- Giá trị khác: Không bắt buộc'
WHERE KEY = 'HIS.DESKTOP.REGISTER.VALIDATE__T_H_X';
COMMIT;