UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn bắt buộc nhập "Phương pháp điều trị" khi kết thúc điều trị.'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập "Phương pháp điều trị" khi "Diện điều trị" là "Điều trị nội trú" và "Loại ra viện" là "Ra viện", "Xin ra viện", "Hẹn khám", "Chuyển viện", "Cấp toa cho về"'|| CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập "Phương pháp điều trị" khi bệnh nhân có chọn thông tin kết thúc khác là “Nghỉ hưởng BHXH" hoặc bệnh nhân điều trị nội trú chọn "Loại ra viện" là "Ra viện", "Xin ra viện", "Hẹn khám", "Chuyển viện", "Cấp toa cho về"'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Không bắt buộc nhập'
WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.RequiredTreatmentMethodOption';