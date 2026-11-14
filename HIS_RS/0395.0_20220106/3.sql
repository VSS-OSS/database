INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE,MODULE_LINKS ) SELECT 
'HIS.Desktop.Plugins.AssignPrescription.AcinInteractiveOption',
'Tùy chọn kiểm tra tương tác thuốc:' || CHR(13) || CHR(10) ||
'- 1: Kiểm tra tương tác thuốc trong cùng 1 ngày chỉ định.' || CHR(13) || CHR(10) ||
'- Khác 1: Chỉ kiểm tra tương tác thuốc trong cùng 1 đơn.'
,'01027', 'HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.AcinInteractiveOption');

INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE,MODULE_LINKS ) SELECT 
'HIS.Desktop.Plugins.AssignPrescription.DrugStoreComboboxOption',
'Cấu hình cho phép chọn 1 hoặc nhiều nhà thuốc khi kê đơn' || CHR(13) || CHR(10) ||
'- 1: Chỉ cho phép chọn 1 nhà thuốc.' || CHR(13) || CHR(10) ||
'- Khác 1: Cho phép chọn nhiều nhà thuốc.'
,'01027', 'HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.DrugStoreComboboxOption');
