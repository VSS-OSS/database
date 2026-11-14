-- 1) Liên thông KSK (QĐ 2062) lên Trục dữ liệu Bộ Y tế
UPDATE HIS_CONFIG
   SET DESCRIPTION    = 'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 2062) lên Trục dữ liệu Bộ Y tế.' || CHR(13) || CHR(10) ||
                        'Giá trị khai báo có dạng <mã cơ sở>|<tài khoản>|<mật khẩu>|<địa chỉ gốc>|<mã GLN cơ sở gửi>|<định dạng dữ liệu>|<mã bên nhận>|<phiên bản>|<loại giao dịch>|<loại thông điệp>|<đường dẫn đăng nhập>|<đường dẫn đẩy dữ liệu>|<khóa ký checksum>' || CHR(13) || CHR(10) ||
                        'Ví dụ: 00000|username|password|https://api-sandbox.emrhub.vn|0000000000000|xml/base64|TTYTQG|1.0.6|sync_checkup|101|/api/auth/login|/api/platform/data-sync/push|MIIEv...AB',
       DESCRIPTION_BK = 'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 2062) lên Trục dữ liệu Bộ Y tế.' || CHR(13) || CHR(10) ||
                        'Giá trị khai báo có dạng <mã cơ sở>|<tài khoản>|<mật khẩu>|<địa chỉ gốc>|<mã GLN cơ sở gửi>|<định dạng dữ liệu>|<mã bên nhận>|<phiên bản>|<loại giao dịch>|<loại thông điệp>|<đường dẫn đăng nhập>|<đường dẫn đẩy dữ liệu>|<khóa ký checksum>' || CHR(13) || CHR(10) ||
                        'Ví dụ: 00000|username|password|https://api-sandbox.emrhub.vn|0000000000000|xml/base64|TTYTQG|1.0.6|sync_checkup|101|/api/auth/login|/api/platform/data-sync/push|MIIEv...AB',
       MODIFY_TIME    = TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS'))
 WHERE KEY = 'MOS.HIS_KSK_SYNC.CONNECTION_INFO';

-- 2) Liên thông KSK (QĐ 2062) lên Hệ thống HSSK điện tử SYT Hà Nội
UPDATE HIS_CONFIG
   SET DESCRIPTION    = 'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 2062) lên Hệ thống Hồ sơ sức khỏe điện tử của SYT Hà Nội.' || CHR(13) || CHR(10) ||
                        'Giá trị khai báo có dạng <mã cơ sở>|<tài khoản>|<mật khẩu>|<địa chỉ gốc>|<mã GLN cơ sở gửi>|<định dạng dữ liệu>|<mã bên nhận>|<phiên bản>|<loại giao dịch>|<loại thông điệp>|<đường dẫn đăng nhập>|<đường dẫn đẩy dữ liệu>|<khóa ký checksum>' || CHR(13) || CHR(10) ||
                        'Ví dụ: 00000|username|password|https://api-hssk.hanoi.gov.vn|0000000000000|xml/base64|VTS|1.0|sync_checkup|101|/api/v1/resource/authentication/login|/api/v1/medical-record/ksk-lien-thong/kham-suc-khoe|MIIEv...AB',
       DESCRIPTION_BK = 'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 2062) lên Hệ thống Hồ sơ sức khỏe điện tử của SYT Hà Nội.' || CHR(13) || CHR(10) ||
                        'Giá trị khai báo có dạng <mã cơ sở>|<tài khoản>|<mật khẩu>|<địa chỉ gốc>|<mã GLN cơ sở gửi>|<định dạng dữ liệu>|<mã bên nhận>|<phiên bản>|<loại giao dịch>|<loại thông điệp>|<đường dẫn đăng nhập>|<đường dẫn đẩy dữ liệu>|<khóa ký checksum>' || CHR(13) || CHR(10) ||
                        'Ví dụ: 00000|username|password|https://api-hssk.hanoi.gov.vn|0000000000000|xml/base64|VTS|1.0|sync_checkup|101|/api/v1/resource/authentication/login|/api/v1/medical-record/ksk-lien-thong/kham-suc-khoe|MIIEv...AB',
       MODIFY_TIME    = TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS'))
 WHERE KEY = 'MOS.HIS_KSK_SYNC.HSSK_HN_2062_CONNECTION_INFO';
commit;
