INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.PrintBordereau.Mps000224.PtttNoParentOption', ('Cấu hình hiển thị danh sách các dịch vụ pttt được in phiếu phụ thu '|| CHR(13) || CHR(10) || 
'- 1: hiển thị các dịch vụ cha và các dịch vụ có thông tin Loại phẫu thuật, thủ thuật.'|| CHR(13) || CHR(10) || 
'- khác 1: chỉ hiển thị các dịch vụ cha'), 'HIS.Desktop.Plugins.Bordereau');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ServiceReq.Test.PrintSplitByType', ('Cấu hình in tách phiếu chỉ định xét nghiệm theo loại Xét nghiệm hay không '|| CHR(13) || CHR(10) || 
'- 1: Tách theo "Loại XN" (được khai báo trong danh mục dịch vụ kỹ thuật.'|| CHR(13) || CHR(10) || 
'- khác 1: Không tách'), 'HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_MEDI_RECORD.RESET_DATE_WITH_OUTPATIENT', ('Cấu hình ngày thực hiện cấp lại mã lưu trữ đối với bệnh nhân ngoại trú. Giá trị nhập theo định dạng: dd/mm. Vd: 25/12'|| CHR(13) || CHR(10) || 
'Khi được cấu hình, thì đến thời điểm này, hệ thống sẽ thực hiện cấp mã tương ứng với năm tiếp theo cho bệnh nhân ngoại trú.' 
), 'HIS.Desktop.Plugins.ExamServiceReqExecute');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.PACS.HL7VERSION', '2', ('Cấu hình phiên bản HL7 sử dụng để tích hợp hệ thống PACS'|| CHR(13) || CHR(10) || 
'1: Phiên bản 23.1' || CHR(13) || CHR(10) ||
'2: Phiên bản 24' || CHR(13) || CHR(10) 
));


UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'MOS.PACS.HL7VERSION' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '25013');


COMMIT;