UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Tùy chọn hiển thị cảnh báo dịch vụ/thuốc/hoạt chất chống chỉ dịnh với ICD:'  || CHR(13) || CHR(10) || 
'- 0: Không thông báo chống chỉ định đối với dịch vụ/thuốc/vật tư được thiết lập phác đồ ICD'  || CHR(13) || CHR(10) || 
'- 1: Thông báo chống chỉ định đối với dịch vụ/thuốc/vật tư được thiết lập phác đồ ICD, và hiển thị đầy đủ các chẩn đoán ICD tương ứng với dịch vụ/thuốc/vật tư đang kê.'  || CHR(13) || CHR(10) || 
'- 2: Chỉ thông báo chống chỉ định đối với dịch vụ/thuốc/vật tư được thiết lập phác đồ ICD và không hiển thị các chẩn đoán ICD tương ứng'
where key = 'HIS.ICD_SERVICE.CONTRAINDICATED.WARNING_OPTION';

UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Tùy chọn cảnh báo số lường xử lý dịch vụ tối đa trên 1 ngày của máy cận lâm sàng:'  || CHR(13) || CHR(10) || 
'- 1 - Cảnh báo'  || CHR(13) || CHR(10) || 
'- 2 - Chặn'  || CHR(13) || CHR(10) || 
'- Khác 1, 2: không kiểm tra'
where key = 'HIS.DESKTOP.HIS_MACHINE.MAX_SERVICE_PER_DAY.WARNING_OPTION';