WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình địa chỉ và tài khoản liên thông cổng dược quốc gia. Dữ liệu cấu hình theo định dạng sau: ' || CHR(13) || CHR(10) ||
'{"Address":"<địa chỉ cổng dược>","Loginname":"<tên đăng nhập>","Password":"<mật khẩu>","MaCoSo":"<Mã cơ sở>"}'
WHERE KEY = 'HIS.Desktop.Plugins.ContactDrugstore__Address_Connect_DuocQuocGia';

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.INTERCONNECTION_PRESCRIPTION.TYPE_DO_NOT_ALLOW_SENDING', null, 
('Điền danh sách mã loại y lệnh không muốn gửi tự động phân cách bởi dấu phẩy.' || CHR(13) || CHR(10) ||
'Các mã được phép điền:'  || CHR(13) || CHR(10) ||
'DK - Đơn phòng khám' || CHR(13) || CHR(10) ||
'DN - Đơn điều trị' || CHR(13) || CHR(10) ||
'DT - Đơn tủ trực' || CHR(13) || CHR(10) ||
'- Không có giá trị sẽ đẩy tất cả'), 'HIS.Desktop.Plugins.InterconnectionPrescription');

COMMIT;