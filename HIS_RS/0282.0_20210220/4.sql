UPDATE HIS_CONFIG SET KEY = 'HIS.Desktop.Plugins.TrackingPrint.OderOption', DESCRIPTION = (
'- 1: Sắp xếp theo thứ tự được thiết lập trong đường dùng (STT lớn hiển thị trước). Nếu thứ tự đường dùng giống nhau sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'|| CHR(13) || CHR(10) || 
'- 2: Sắp xếp theo nhóm thuốc (phóng xạ, gây nghiện, hướng thần, kháng sinh, điều trị lao, corticoid, và thuốc khác) (STT lớn hiển thị trước). Trong cùng nhóm thuốc, thì sắp xếp theo thứ tự được thiết lập trong đường dùng (STT lớn hiển thị trước). Nếu thứ tự đường dùng và nhóm thuốc giống nhau sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'|| CHR(13) || CHR(10) || 
'- 3: Sắp xếp theo thứ tự được thiết lập trong đường dùng (STT nhỏ hiển thị trước). Nếu thứ tự đường dùng giống nhau sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'|| CHR(13) || CHR(10) || 
'- 0: Sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)')
 WHERE KEY = 'HIS.Desktop.Plugins.TrackingPrint.IsOrderByType';


UPDATE HIS_CONFIG SET DESCRIPTION = ('Cấu hình phiên bản HL7 sử dụng để tích hợp hệ thống PACS' || CHR(13) || CHR(10) || 
'- 1: Phiên bản 2.3.1' || CHR(13) || CHR(10) || 
'- 2: Phiên bản 2.4'|| CHR(13) || CHR(10)) 
WHERE KEY = 'MOS.PACS.HL7VERSION';

COMMIT;