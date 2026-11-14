INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.InstructionTimeServiceMustBeGreaterThanStartTimeExam', '', 
'Cấu hình khoảng thời gian không được phép chỉ định, kê đơn ở phòng khám tính từ thời gian bắt đầu khám (tính theo giây)'
, '01092',  'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.ServiceReqUpdateInstruction'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.InstructionTimeServiceMustBeGreaterThanStartTimeExam');