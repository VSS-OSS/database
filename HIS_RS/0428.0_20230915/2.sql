UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Tùy chọn cảnh báo khi y lệnh chưa gán tờ điều trị khi chuyển khoa và kết thúc điều trị'|| CHR(13) || CHR(10) ||
  '- 0: Không kiểm tra'|| CHR(13) || CHR(10) ||
  '- 1: Chặn không cho thực hiện với y lệnh ngoại trừ Giường, Suất ăn. Với đơn thuốc ngoài kho thì kiểm tra theo cấu hình HIS.Desktop.Plugins.TrackingPrint.IsNotShowOutMediAndMate (nếu = 1 thì phải gắn vào tờ điều trị)'|| CHR(13) || CHR(10) ||
  '- 2: Cảnh báo và vẫn cho thực hiện với y lệnh ngoại trừ Giường, Suất ăn. Với đơn thuốc ngoài kho thì kiểm tra theo cấu hình HIS.Desktop.Plugins.TrackingPrint.IsNotShowOutMediAndMate (nếu = 1 thì phải gắn vào tờ điều trị)'|| CHR(13) || CHR(10) ||
  '- 3: Cảnh báo và vẫn cho thực hiện với y lệnh ngoại trừ Giường, Suất ăn, Vật tư. Không cảnh báo với đơn kê ngoài kho.'
  WHERE KEY = 'HIS.Desktop.Plugins.TransDepartment.WarningOptionInCaseOfUnassignTrackingServiceReq';