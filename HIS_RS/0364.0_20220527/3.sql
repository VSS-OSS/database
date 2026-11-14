INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.AssignPrescription.GroupOption','',
'Tùy chọn gom nhóm cha tại chức năng kê đơn:'|| CHR(13) || CHR(10) ||
'- 1: Gom theo nhóm' || CHR(13) || CHR(10) ||
'- Khác 1: Không gom nhóm',
'HIS.Desktop.Plugins.AssignPrescription');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_SERVICE_REQ.ALLOW_FINISH_WHEN_ACCOUNT_IS_DOCTOR','',
'- 1: Cho phép kết thúc xử lý dịch vụ khi tài khoản là bác sỹ. Các tài khoản khác không được phép kết thúc' || CHR(13) || CHR(10) ||
'- Khác 1: Tất cả tài khoản đều được phép kết thúc',
'HIS.Desktop.Plugins.ServiceExecute');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_TREATMENT.IN_CODE_GENERATE_TYPE_OPTION','','Cấu hình kiểu sinh số vào viện'|| CHR(13) || CHR(10) ||
'- 1: Số vào viện tăng liên tục (không cấp lại số cũ)' || CHR(13) || CHR(10) ||
'- Khác 1: Số vào viện liên tiếp',
'');

commit;