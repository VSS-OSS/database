INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredPriorityOption', 'Tùy chọn bắt buộc nhập "Hình thức" trong màn hình "Xử lý Phẫu thuật thủ thuật".'|| CHR(13) || CHR(10) || 
'- 1: Luôn bắt buộc nhập "Hình thức"'|| CHR(13) || CHR(10) || 
'- 2: Chỉ bắt buộc nhập "Hình thức" với dịch vụ loại là "Phẫu thuật"'|| CHR(13) || CHR(10) || 
'- Giá trị khác: Không bắt buộc nhập "Hình thức"','0', 'HIS.Desktop.Plugins.SurgServiceReqExecute');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredMannerOption', 'Tùy chọn bắt buộc nhập "Cách thức" trong màn hình "Xử lý Phẫu thuật thủ thuật".'|| CHR(13) || CHR(10) || 
'- 1: Luôn bắt buộc nhập "Cách thức"'|| CHR(13) || CHR(10) || 
'- 2: Chỉ bắt buộc nhập "Cách thức" với dịch vụ loại là "Phẫu thuật"'|| CHR(13) || CHR(10) || 
'- Giá trị khác: Không bắt buộc nhập "Cách thức"','0', 'HIS.Desktop.Plugins.SurgServiceReqExecute');


INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredMethodOption', 'Tùy chọn bắt buộc nhập "Phương pháp" trong màn hình "Xử lý Phẫu thuật thủ thuật".'|| CHR(13) || CHR(10) || 
'- 1: Luôn bắt buộc nhập "Phương pháp"'|| CHR(13) || CHR(10) || 
'- 2: Chỉ bắt buộc nhập "Phương pháp" với dịch vụ loại là "Phẫu thuật"'|| CHR(13) || CHR(10) || 
'- Giá trị khác: Không bắt buộc nhập "Phương pháp"','0', 'HIS.Desktop.Plugins.SurgServiceReqExecute');

Commit;


UPDATE HIS_CONFIG SET VALUE = 1 WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredPriorityOption'
AND (EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.MannerMethodPriorityIsRequired' AND VALUE = '1')
OR EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.IsRequiredPtttPriority' AND VALUE = '1')
);

UPDATE HIS_CONFIG SET VALUE = 1 WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredMannerOption'
AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.MannerMethodPriorityIsRequired' AND VALUE = '1');

UPDATE HIS_CONFIG SET VALUE = 1 WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredMethodOption'
AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.MannerMethodPriorityIsRequired' AND VALUE = '1');