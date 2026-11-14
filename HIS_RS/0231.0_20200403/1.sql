WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.MAX_SUSPENDING_DAY_ALLOWED_FOR_IN_PATIENT_PRESCRIPTION', NULL, 'Cấu hình số ngày tối đa - nếu khoa có đơn điều trị/đơn tủ trực quá số ngày này vẫn chưa được thực xuất sẽ không cho phép tạo đơn điều trị mới.', 'HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_IMP_MEST.MAX_SUSPENDING_DAY_ALLOWED_FOR_PRESCRIPTION', NULL, 'Cấu hình số ngày tối đa, nếu khoa có phiếu thu hồi từ đơn thuốc/vật tư quá số ngày này vẫn chưa được thực nhập sẽ không cho phép tạo phiếu thu hồi mới.', 'HIS.Desktop.Plugins.MobaCabinetCreate,HIS.Desktop.Plugins.MobaPrescriptionCreate');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ExamServiceReqExecute.AddExam.DefaultIsNotRequireFeeForNonBhyt', '0', 'Tự động check "thu sau" khi xử trí khám thêm với đối tượng không phải BHYT', 'HIS.Desktop.Plugins.ExamServiceReqExecute');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES('HIS.Desktop.Plugins.AssignPrescriptionPK.BhytServiceColorCode', '', 'Mã màu của thuốc/vật tư BHYT (gồm 3 giá trị theo bảng màu RGB) cho phép hiển thị ở màn hình kê đơn. Nếu không điền, thì mặc định hiển thị màu đen', 'HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES('HIS.Desktop.Plugins.AssignService.BhytServiceColorCode', '', 'Mã màu của dịch vụ BHYT (gồm 3 giá trị theo bảng màu RGB) cho phép hiển thị ở màn hình chỉ định DVKT. Nếu không điền, thì mặc định hiển thị màu đen', 'HIS.Desktop.Plugins.AssignService');