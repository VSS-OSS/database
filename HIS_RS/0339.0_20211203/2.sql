UPDATE HIS_CONFIG SET
DESCRIPTION = '- 1: Không cho phép sửa đối tượng thanh toán khi dịch vụ đã được tạm ứng/thanh toán (và chưa bị hoàn ứng hoặc bị hủy)' || CHR(13) || CHR(10) ||
'- Khác 1: Không chặn. (chỉ chặn trong trường hợp người dùng sửa chỉ định để xóa dịch vụ đã được tạm ứng/thanh toán)'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.DO_NOT_ALLOW_TO_EDIT_IF_PAID';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_HEIN_APPROVAL.SYNC_XML_FPT_OPTION', null, 
'Cấu hình khai báo thông tin kết nối backdend phục vụ tạo dữ liệu XML đồng bộ sang hệ thống PFT.' || CHR(13) || CHR(10) ||
' Giá trị cấu hình có dạng <địa chỉ>|tài khoản|Mật khẩu' || CHR(13) || CHR(10) ||
'Ví dụ: http://192.168.1.201:8765/|mos|mos'
, '');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.DO_NOT_ALLOW_TO_LOCK_FEE_IF_MUST_PAY', null, 
'Cấu hinh chặn khóa viện phí khi hồ sơ còn dịch vụ chưa thanh toán.' || CHR(13) || CHR(10) ||
'1- Chặn' || CHR(13) || CHR(10) ||
'khác 1: Không chặn'
, 'HIS.Desktop.Plugins.Transaction');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.LIS.LABCONN.IS_SEND_REQUEST', null, 
'Có gửi yêu cầu sang hệ thống LIS Labconn hay không' || CHR(13) || CHR(10) ||
'1 - Có' || CHR(13) || CHR(10) ||
'Khác 1 - Không'
, '');

COMMIT;