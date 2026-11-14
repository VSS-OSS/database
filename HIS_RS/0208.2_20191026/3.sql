WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ServiceExecute.IsNotShowingImgAreaForDiagnosticImgServiceReq','0','1: Ẩn vùng hiển thị ảnh trong màn hình xử lý chỉ định chẩn đoán hình ảnh (xquang, CT, MRI)','HIS.Desktop.Plugins.ServiceExecute');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ServiceExecute.MustHavePresBeforeExecuteWithDiagnosticImgServiceReq','0','1: Bắt buộc phải chỉ định thuốc/vật tư tiêu hao trước khi xử lý chỉ định "chẩn đoán hình ảnh"','HIS.Desktop.Plugins.ServiceExecute');