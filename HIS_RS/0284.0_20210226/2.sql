INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TrackingCreate.CreateOption','1','Tùy chọn khi tạo thông tin tờ điều trị'|| CHR(13) || CHR(10) || 
'1 - Tại màn hình "Tạo tờ điều trị", cần "Lưu" tờ điều trị trước sau đó mới cho phép chỉ định dịch vụ kỹ thuật/đơn thuốc mới/thông tin chăm sóc để gắn vào tờ điều trị đó'|| CHR(13) || CHR(10) || 
'2 - Tại màn hình "Tạo tờ điều trị", cho phép định dịch vụ kỹ thuật/đơn thuốc mới/thông tin chăm sóc trước, sau đó mới "Lưu" nội dung tờ điều trị','HIS.Desktop.Plugins.TrackingCreate');


UPDATE HIS_CONFIG SET DESCRIPTION = ('Tùy chọn cho phép tick "Không thực hiện" với các dịch vụ đã đóng tiền'|| CHR(13) || CHR(10) || 
'1 - Cho phép với các dịch vụ chưa đóng tiền hoặc [mới chỉ có phiếu tạm thu dịch vụ và người dùng là tài khoản quản trị hoặc là người chỉ định y lệnh] '|| CHR(13) || CHR(10) || 
'0 - Không cho phép.')
WHERE KEY = 'MOS.HIS_SERE_SERV.ALLOW_NO_EXECUTE_FOR_PAID_SERVICE_OPTION';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.LIS_SID_LENGTH','9',('Tùy chọn độ dài của trường SID (sử dụng cho hệ thống LIS tích hợp như: Roche, Labconn, ...)'|| CHR(13) || CHR(10) || 
'Lưu ý: Chỉ cho phép nhập giá trị nhỏ hơn hoặc bằng 12. Trong trường hợp không cấu hình thì mặc định độ dài sẽ là 9.'), 'HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.LIS.LABCONN.IS_USING_SID_INSTEAD_OF_SERVICE_REQ_CODE','9',('Tùy chọn sử dụng trường SID (trường BARCODE trong HIS_SERVICE_REQ) thay vì trường mã y lệnh khi giao tiếp với hệ thống Labconn hay không'|| CHR(13) || CHR(10) || 
'1: Sử dụng SID'|| CHR(13) || CHR(10) || 
'Khác 1: Sử dụng mã y lệnh'
), 'HIS.Desktop.Plugins.AssignService');

--Update cau hinh danh cho vien Bach Mai
UPDATE HIS_CONFIG SET VALUE = '10' WHERE EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01929') AND KEY = 'MOS.HIS_SERVICE_REQ.LIS_SID_LENGTH';
UPDATE HIS_CONFIG SET VALUE = '1' WHERE EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01929') AND KEY = 'MOS.LIS.LABCONN.IS_USING_SID_INSTEAD_OF_SERVICE_REQ_CODE';

COMMIT;