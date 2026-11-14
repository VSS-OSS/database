UPDATE HIS_CONFIG SET DESCRIPTION = (
'- 1: Sắp xếp theo thứ tự được thiết lập trong đường dùng (STT lớn hiển thị trước). Nếu thứ tự đường dùng giống nhau sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'|| CHR(13) || CHR(10) || 
'- 2: Sắp xếp theo nhóm thuốc (phóng xạ, gây nghiện, hướng thần, kháng sinh, điều trị lao, corticoid, và thuốc khác) (STT lớn hiển thị trước). Trong cùng nhóm thuốc, thì sắp xếp theo thứ tự được thiết lập trong đường dùng (STT lớn hiển thị trước). Nếu thứ tự đường dùng và nhóm thuốc giống nhau sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'|| CHR(13) || CHR(10) || 
'- 3: Sắp xếp theo thứ tự được thiết lập trong đường dùng (STT nhỏ hiển thị trước). Nếu thứ tự đường dùng giống nhau sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'|| CHR(13) || CHR(10) || 
'- 4: Sắp xếp theo thứ tự được thiết lập trong dòng thuốc, đường dùng, nhóm thuốc và dạng bào chế ( STT lớn trước STT nhỏ, không có STT ở cuối). Nếu thứ tự đều bằng nhau thì xếp theo thứ tự kê của bác sỹ.'|| CHR(13) || CHR(10) ||
'- 0: Sắp xếp theo thứ tự kê của bác sỹ (kê trước hiển thị trước)'
)
WHERE KEY = 'HIS.Desktop.Plugins.TrackingPrint.OderOption';

COMMIT;