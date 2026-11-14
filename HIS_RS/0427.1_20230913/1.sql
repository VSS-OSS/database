INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TREATMENT.SERVICE_FINISH_TIME_MUST_BE_LESS_THAN_PRES_TIME_OPTION', '', 
'Khai báo thời gian bắt buộc thời gian kết thúc dịch vụ cận lâm sàng phải nhỏ hơn thời gian kê đơn (sau bao nhiêu phút). Xử lý nếu thời gian kết thúc dịch vụ CLS -  Kê đơn ≥ Giá trị của cấu hình thì không được kê đơn. Không áp dụng với các dịch vụ được khai báo tự động kết thúc theo key cấu hình MOS.HIS_TREATMENT.AUTO_FINISH_SERVICE_REQ.SERVICE_CODE',
'01067',  'HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.SERVICE_FINISH_TIME_MUST_BE_LESS_THAN_PRES_TIME_OPTION');

UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Khai báo thời gian bắt buộc thời gian kết thúc dịch vụ cận lâm sàng phải nhỏ hơn thời gian ra viện (sau bao nhiêu phút). Xử lý nếu thời gian kết thúc dịch vụ CLS - thời gian ra viện ≥ Giá trị của cấu hình thì không được kết thúc điều trị. Không áp dụng với các dịch vụ được khai báo tự động kết thúc theo key cấu hình MOS.HIS_TREATMENT.AUTO_FINISH_SERVICE_REQ.SERVICE_CODE'
  WHERE KEY = 'MOS.HIS_TREATMENT.SERVICE_FINISH_TIME_MUST_BE_LESS_THAN_OUT_TIME_OPTION';