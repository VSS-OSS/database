update his_config set description = 'Tùy chọn bắt buộc nhập Quá trình bệnh lý và diễn biến lâm sàng'  || CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập đối với hồ sơ điều trị ngoại trú'  || CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập đối với hồ sơ điều trị nội trú, điều trị ngoại trú hoặc điều trị ban ngày.'  || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc'
where key = 'HIS.Desktop.Plugins.TreatmentFinish.PathologicalProcessOption';