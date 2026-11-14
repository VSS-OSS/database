INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.TrackingCreate.IsReadOnlyCareInstruction','1','Tùy chọn cho phép nhập hay không nhập ô "theo dõi - chăm sóc"'  || CHR(13) || CHR(10) ||
'1- Cho phép nhập.'  || CHR(13) || CHR(10) ||
'Khác 1- Không cho phép nhập.','HIS.Desktop.Plugins.TrackingCreate');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignPrescription.ConnectDrugInterventionInfo', null, 
'Cấu hình có tích hợp hệ thống kiểm tra đơn thuốc hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'1 - Có kết nốio' || CHR(13) || CHR(10) ||
'Khác 1 - Không kết nối'
, 'HIS.Desktop.Plugins.DrugInterventionInfo,HIS.Desktop.Plugins.ServiceReqList,HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_DRUG_INTERVENTION.CONNECTION_INFO', null, 
'Cấu hình khai báo thông tin địa chỉ hệ thống kiểm tra đơn thuốc', 'HIS.Desktop.Plugins.DrugInterventionInfo,HIS.Desktop.Plugins.AssignPrescriptionPK');
COMMIT;