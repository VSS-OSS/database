UPDATE HIS_CONFIG SET DESCRIPTION = '- 1: Chỉ xem kết quả CLS khi y lệnh hoàn thành' || CHR(13) || CHR(10) ||
'- 2: Dịch vụ xét nghiệm chỉ được xem kết quả khi y lệnh hoàn thành. Còn các dịch vụ khác luôn xem được kết quả.' || CHR(13) || CHR(10) ||
'- Khác: Luôn xem được kết quả' 
WHERE KEY = 'HIS.Desktop.Plugins.ContentSubclinical.ShowResultWhenReqComplete';