UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tài khoản và mật khẩu đăng nhập cổng bảo hiểm xã hội theo định dạng: tên_đăng_nhập:mật_khẩu. Vd: 00001_BV:Bvd11111' WHERE KEY = 'HIS.CHECK_HEIN_CARD.BHXH.LOGIN.USER_PASS';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.DESKTOP.PRESCRIPTION.ATC_CODE_OVERLAP.WARNING_OPTION','0','Tùy chọn cảnh báo trùng mã ATC khi kê đơn:'|| CHR(13) || CHR(10) || 
'1 - Cảnh báo.'|| CHR(13) || CHR(10) || 
'0 - Không.','HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_SERE_SERV.ALLOW_NO_EXECUTE_FOR_PAID_SERVICE_OPTION','0','Tùy chọn cho phép tick "Không thực hiện" với các dịch vụ đã đóng tiền'|| CHR(13) || CHR(10) || 
'1 - Cho phép với các dịch vụ chưa đóng tiền hoặc mới chỉ có phiếu tạm thu dịch vụ'|| CHR(13) || CHR(10) || 
'0 - Không cho phép.','HIS.Desktop.Plugins.Bordereau');

COMMIT;