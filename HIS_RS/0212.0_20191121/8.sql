WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.SPLIT_PRES_BY_GROUP_OPTION', '0', 'Tùy chọn tách đơn theo loại thuốc/vật tư. 1: Tách ra "gây nghiện", "hướng thần", "sản phẩm hỗ trợ" (bao gồm vật tư + thực phẩm chức năng), "thuốc thường"', 'HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.GENERATE_OUT_CODE_IN_CASE_OF_TEMP_FINISHING', '0', '1: Cho phép sinh số "chuyển viện" trong trường hợp lưu tạm khi kết thúc điều trị. 0: Không cho phép', 'HIS.Desktop.Plugins.TreatmentFinish');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.IsNotRequiredRightTypeInCaseOfHavingAreaCode', '0', '1: Cho phép chọn loại là đúng tuyến mà không phải nhập "trường hợp" nếu có thông tin "khu vực" (K1, K2, K3). 0: Vẫn bắt buộc nhập "trường hợp" nếu người dùng chọn đúng tuyến nhưng mã KCB ban đầu khác với mã của BV', 'HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.CallPatientTypeAlter');
