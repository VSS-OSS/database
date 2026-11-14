WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TransactionBill.IsCheckedAutoRepayAsDefault', '0', '1: Tự động thực hiện hoàn ứng nếu sau khi thanh toán, bệnh nhân vẫn còn thừa tiền', 'HIS.Desktop.Plugins.TransactionBill');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ExecuteRoom.RequestLimitWarningOption', '1', '1: Cảnh báo số lượt xử lý BHYT theo tài khoản. 2: Cảnh báo số lượt xử lý theo bàn', 'HIS.Desktop.Plugins.ExecuteRoom');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cho phép lưu nhiều hồ sơ điều trị trong ngày hay không với cùng 1 bệnh nhân.' || CHR(13) || CHR(10) ||
' 1: Cho phép.' || CHR(13) || CHR(10) ||
' 2: Chỉ cho phép với bệnh nhân cấp cứu.' || CHR(13) || CHR(10) ||
' 3: Một bệnh nhân được phép tạo nhiều hồ sơ điều trị nếu không có 2 hồ sơ điều trị BHYT. ' || CHR(13) || CHR(10) ||
' 4: Không cho phép. ' || CHR(13) || CHR(10) ||
' 5: Không giới hạn với hồ sơ không phải BHYT. Với hồ sơ BHYT, thì bệnh nhân BHYT chỉ được tạo 1 hồ sơ "không phải cấp cứu" trong ngày, các hồ sơ còn lại bắt buộc phải check "Là cấp cứu"',
MODULE_LINKS = 'HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.ImportRegisterByXml,HIS.Desktop.Plugins.RegisterExamKiosk'
WHERE KEY = 'MOS.TREATMENT.MANY_TREATMENT_PER_DAY_OPTION';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Thiết lập các vai trò hiển thị mặc định danh sách kíp thực hiện trong màn hình "Xử lý phẫu thuật, thủ thuật".'  || CHR(13) || CHR(10) ||
'Khai báo bằng cách điền các mã vai trò ngăn cách bằng dấu phẩy (vd: 02,03,04)'
WHERE KEY = 'HIS.DESKTOP.PLUGINS.SURGSERVICEREQEXECUTE.EXECUTE_ROLE_DEFAULT';

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.MannerMethodPriorityIsRequired', '0', 'Cấu hình bắt buộc nhập các thông tin "Cách thức", "Phương pháp" và "Hình thức" ở màn hình "Xử lý phẫu thuật, thủ thuật" hay không.' || CHR(13) || CHR(10) || ' 1: Bắt buộc nhập' || CHR(13) || CHR(10) || ' Khác 1: Không bắt buộc nhập', 'HIS.Desktop.Plugins.SurgServiceReqExecute');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.IS_WARNING_NO_INVOICE_INFO_MATERIAL_WHEN_FINISHING', '0', '1: Thực hiện cảnh báo nếu tồn tại vật tư thiếu thông tin hóa đơn chứng từ nhập (phiếu nhập NCC tương ứng với vật tư đó thiếu thông tin "số chứng từ" hoặc "ngày chứng từ")', 'HIS.Desktop.Plugins.TreatmentFinish');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TRANSACTION.VERIFY_INVOICE_INFO_MATERIAL_BEFORE_BILLING', '0', '1: Không cho phép thanh toán nếu tồn tại vật tư thiếu thông tin hóa đơn chứng từ nhập (phiếu nhập NCC tương ứng với vật tư đó thiếu thông tin "số chứng từ" hoặc "ngày chứng từ")', 'HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.TransactionBillTwoInOne');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.VERIFY_INVOICE_INFO_MATERIAL_BEFORE_LOCK_FEE', '0', '1: Không cho phép duyệt khóa viện phí nếu tồn tại vật tư thiếu thông tin hóa đơn chứng từ nhập (phiếu nhập NCC tương ứng với vật tư đó thiếu thông tin "số chứng từ" hoặc "ngày chứng từ")','HIS.Desktop.Plugins.TreatmentLockFee');

INSERT INTO HIS_CONFIG(KEY, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.XML4210_COLLINEAR_FOLDER_PATH', 'Cấu hình thư mục lưu file XML4210 thông tuyến (file XML được xuất trong trường hợp hồ sơ chưa duyệt khóa viện phí)', 'HIS.Desktop.Plugins.TreatmentFinish');

DELETE FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.AUTO_STORE_OUTPATIENT_MEDI_RECORD_AFTER_CREATING';

INSERT INTO HIS_CONFIG(KEY, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_MEDI_RECORD.AUTO_STORED_WITH_OUTPATIENT_MEDI_RECORD', '1: Tự động "nhập kho" nếu bệnh án được tạo ở khoa phòng và loại là bệnh án điều trị ngoại trú', 'HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExecuteRoom');

--Bat key cau hinh tuong ung voi vien Tim Ha Noi
UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'MOS.HIS_MEDI_RECORD.AUTO_STORED_WITH_OUTPATIENT_MEDI_RECORD' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01919');

UPDATE HIS_CONFIG SET KEY = 'HIS.Desktop.WarningOverExam', DESCRIPTION = 'Tùy chọn cảnh báo vượt số lượng khám trong ngày. ' || CHR(13) || CHR(10) ||
'- 0: Không kiểm tra. '  || CHR(13) || CHR(10) ||
'- 1: Kiểm tra và hiển thị thông báo (nhưng vẫn cho xử lý tiếp) nếu vượt quá số lượng khai báo.' || CHR(13) || CHR(10) ||
'- 2: Kiểm tra và chặn nếu vượt quá số lượng khai báo' 
WHERE KEY = 'HIS.Desktop.WarningOverExamBhyt';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình cho phép nhập 2 phiếu cùng nhà cung cấp và trùng số chứng từ hay không.'  || CHR(13) || CHR(10) ||
'- 1: Cho phép. Khi người dùng nhập trùng số chứng từ sẽ hiển thị cảnh báo, nếu người dùng nhấn "Đồng ý" thì vẫn cho phép nhập tiếp'  || CHR(13) || CHR(10) ||
'- Khác 1: Không cho phép', MODULE_LINKS = 'HIS.Desktop.Plugins.ImpMestCreate'
WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.AllowDuplicateDocumentNumberInTheSameSupplier';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình bắt buộc nhập thông tin chứng từ (số chứng từ, ngày chứng từ) khi nhập nhà cung cấp hay không.'  || CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập số chứng từ, ngày chứng từ'  || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc, chỉ hiển thị cảnh báo'
WHERE KEY = 'His.Desktop.Plugins.ImpMestCreate.SupplierImpMest.MustEnterDocumentNumberAndDocumentDate';

UPDATE HIS_CONFIG SET VALUE = '1' WHERE (VALUE = '0' OR (VALUE IS NULL AND DEFAULT_VALUE = '0')) AND KEY = 'His.Desktop.Plugins.ImpMestCreate.SupplierImpMest.MustEnterDocumentNumberAndDocumentDate'; 

UPDATE HIS_CONFIG SET VALUE = '0' WHERE (VALUE = '1' OR (VALUE IS NULL AND DEFAULT_VALUE = '1')) AND KEY = 'His.Desktop.Plugins.ImpMestCreate.SupplierImpMest.MustEnterDocumentNumberAndDocumentDate';

UPDATE HIS_CONFIG SET DEFAULT_VALUE = '1' WHERE KEY = 'His.Desktop.Plugins.ImpMestCreate.SupplierImpMest.MustEnterDocumentNumberAndDocumentDate';


COMMIT;