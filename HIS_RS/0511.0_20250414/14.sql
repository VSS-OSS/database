UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình hệ thống khai báo thông tin liên thông hệ thống hồ sơ sức khỏe của SYT.'  || CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng <tài khoản>|<mật khẩu>|<địa chỉ đăng nhập>|<địa chỉ gửi 4210>|<địa chỉ gửi 130>|<địa chỉ gửi check-in>' || CHR(13) || CHR(10) ||
'Ví dụ: 00000|123456|https://api-hssk.hanoi.gov.vn/api/v1/resource/authentication/login|https://api-hssk.hanoi.gov.vn/api/v1/dataexchange/upload4210|https://api-hssk.hanoi.gov.vn/api/v1/dataexchange/upload130'
WHERE KEY  = 'HIS.HSSK_SYT.CONNECTION_INFO';
COMMIT; 