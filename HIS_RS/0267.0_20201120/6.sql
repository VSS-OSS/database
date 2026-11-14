INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.AutoFocusToSavePrintAfterChoosingExam', '0', ('- 1: Ở màn hình "Tiếp đón 2", tự động focus con trỏ chuột vào nút "Lưu in" sau khi chọn công khám'
|| CHR(13) || CHR(10) ||
'- Khác 1: Tự động focus con trỏ chuột vào nút "Lưu"')
, 'HIS.Desktop.Plugins.RegisterV2');

UPDATE HIS_CONFIG SET VALUE = '1' WHERE EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01923') AND KEY = 'HIS.Desktop.Plugins.Register.AutoFocusToSavePrintAfterChoosingExam';


INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('EXE.WAITING_SCREEN.FONT_SIZE__LABEL_SO_THU_TU_BENH_NHAN_DANG_DUOC_GOI', '40', 'Cấu hình cỡ chữ của các label "Mời bệnh nhân", "vào", "Phòng khám" trên  màn hình chờ phòng khám 5' , 'HIS.Desktop.Plugins.CallPatientVer5');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.DESKTOP.HIS_MACHINE.MAX_SERVICE_PER_DAY.WARNING_OPTION', '0', 'Tùy chọn cảnh báo số lường xử lý dịch vụ tối đa trên 1 ngày của máy cận lâm sàng: ' || CHR(13) || CHR(10) ||
'1 - Có. ' || CHR(13) || CHR(10) ||
'0 - Không. Mặc định 0'
, 'HIS.Desktop.Plugins.ExecuteRoom,HIS.Desktop.Plugins.ServiceExecute');


INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TRANS_REQ.HASH_KEY', null, 'Cấu hình Key mã hóa phục vụ thanh toán KEYPAY paylater', 'HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.TransactionBillTwoInOne');

--Bat option nay cho Da khoa thanh pho Thai Binh va Da khoa huyen Hung Ha
UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'HIS.DESKTOP.HIS_MACHINE.MAX_SERVICE_PER_DAY.WARNING_OPTION' AND EXISTS (SELECT 1 FROM HIS_BRANCH B WHERE B.HEIN_MEDI_ORG_CODE IN ('34008', '34002'));