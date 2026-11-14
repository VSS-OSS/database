INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ConnectionTest.PrintTestResultSplitByType', null, 
'Cấu hình  thực hiện in tách phiếu kết quả xét nghiệm theo "Loại xét nghiệm" được khai báo trong Danh mục dịch vụ kỹ thuật (TEST_TYPE_ID trong HIS_SERVICE)' || CHR(13) || CHR(10) ||
'1: In tách Mps' || CHR(13) || CHR(10) ||
'Khác 1: Không tách');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ServiceReq.Sugr.PrintSplitByType',
'Cấu hình in tách phiếu chỉ định phẫu thuật, thủ thuật' || CHR(13) || CHR(10) ||
'- 1: Tách theo "Loại PTTT" được khai báo trong danh mục dịch vụ kỹ thuật.' || CHR(13) || CHR(10) ||
'- khác 1: Không tách');

COMMIT;