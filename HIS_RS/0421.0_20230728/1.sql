UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Cấu hình tùy chọn chặn khi thời gian bắt đầu, kết thúc hoặc trả kết quả nhỏ hơn thời gian y lệnh:' || CHR(13) || CHR(10) ||
                    '- 1: Chặn với tất cả các loại y lệnh.' || CHR(13) || CHR(10) ||
                    '- 2: Chặn với y lệnh không phải là đơn phòng khám, đơn tủ trực, đơn điều trị' || CHR(13) || CHR(10) ||
                    'Khác 1, 2: không chặn.',
    MODULE_LINKS='HIS.Desktop.Plugins.ServiceReqUpdateInstruction, HIS.Desktop.Plugins.ServiceExecute, HIS.Desktop.Plugins.ConnectionTest, HIS.Desktop.Plugins.ReturnMicrobiologicalResults'
  WHERE Key = 'HIS.Desktop.Plugins.StartTimeMustBeGreaterThanInstructionTime';