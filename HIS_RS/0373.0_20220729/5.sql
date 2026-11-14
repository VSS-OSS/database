UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Tùy chọn Cảnh báo dịch vụ/thuốc/hoạt chất chống chỉ dịnh với ICD:'  || CHR(13) || CHR(10) || 
'0 - Không chặn/cảnh báo.'  || CHR(13) || CHR(10) || 
'1 - Chặn.'  || CHR(13) || CHR(10) || 
'2 - Cảnh báo.'  || CHR(13) || CHR(10) || 
'3- Chặn chống chỉ định đối với dịch vụ/thuốc/vt được thiết lập phác đồ ICD, và hiển thị thông báo đầy đủ các chẩn đoán ICD tương ứng với thuốc/dịch vụ đang kê.'
where key = 'HIS.ICD_SERVICE.CONTRAINDICATED.WARNING_OPTION';