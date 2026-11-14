INSERT INTO HIS_CONFIG ( KEY, DEFAULT_VALUE, CONFIG_CODE, MODULE_LINKS, DESCRIPTION )
    SELECT
        'HIS.HSSK_SYT.CONNECTION_INFO', '', '01109', 'HIS.Desktop.Plugins.SyncHsskSyt',
        'Cấu hình hệ thống khai báo thông tin liên thông hệ thống hồ sơ sức khỏe của SYT.'
        || CHR(13) || CHR(10) || 'Giá trị khai báo có dạng <tài khoản>|<mật khẩu>|<địa chỉ đăng nhập>|<địa chỉ gửi XML 4210>|<địa chỉ gửi 130>'
        || CHR(13) || CHR(10) || 'Ví dụ: 00000|123456|https://api-hssk.hanoi.gov.vn/api/v1/resource/authentication/login|https://api-hssk.hanoi.gov.vn/api/v1/dataexchange/upload4210|https://api-hssk.hanoi.gov.vn/api/v1/dataexchange/upload130'
    FROM
        DUAL
    WHERE
        NOT EXISTS ( SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.HSSK_SYT.CONNECTION_INFO' );
COMMIT;