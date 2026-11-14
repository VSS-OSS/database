WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET KEY = 'HIS.PHIEU_CONG_KHAI_DICH_VU.DAY_SIZE' WHERE KEY = 'HIS.PHIEU_CONG_KHAI_THUOC.DAY_SIZE';

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) SELECT 'HIS.PHIEU_CONG_KHAI_THUOC.DAY_SIZE', VALUE, '10', 'Cấu hình số lượng ngày tối đa hiển thị trên 1 trang tại phiếu công khai thuốc/vật tư (Mps000088, Mps000116)', 'HIS.Desktop.Plugins.PublicMedicineByPhased,HIS.Desktop.Plugins.PublicMedicineByDate' FROM HIS_CONFIG WHERE KEY = 'HIS.PHIEU_CONG_KHAI_DICH_VU.DAY_SIZE';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn tự động tích checkbox kết chuyển lúc thanh toán. Giá trị 1 - Không tích, Giá trị 2 - Tích, Giá trị 3 - Tích khi thanh toán hồ sơ đã kết thúc điều trị. Giá trị 4: Checkbox "Kết chuyển" sẽ bị disable, không cho phép người dùng sửa. Phần mềm sẽ tự động check nếu người dùng nhấn nút "Thanh toán", bỏ check nếu người dùng nhấn nút "Thu trực tiếp"' WHERE KEY = 'HIS.TRANSACTION.BILL.AUTO_CARRY_FORWARD';


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.DESKTOP.XML4210.AUTO_LOAD_FILE.DAY_NUMBER','2','Số ngày lấy dữ liệu load file XML theo ngày khóa viện phí. Chỉ lấy các hồ sơ có ngày khóa viện phí (ngày kết thúc điều trị với trường hợp xml thông tuyến) >= (ngày hiện tại - số ngày cấu hình)','HIS.Desktop.Plugins.ExportXmlQD4210,HIS.Desktop.Plugins.Xml4210Collinear');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.PRESCRIPTION.IS_TRACKING_REQUIRED', '0', '1: Bắt buộc nhập tờ điều trị khi kê đơn', 'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.ASSIGN_SERVICES.IS_TRACKING_REQUIRED', '0', '1: Bắt buộc nhập tờ điều trị khi chỉ định DVKT', 'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan');


INSERT INTO HIS_ROOM_TYPE_MODULE(ROOM_TYPE_ID,MODULE_LINK) VALUES (6, 'HIS.Desktop.Plugins.Xml4210Collinear');