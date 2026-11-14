INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.MedicalStoreV2.IsRequiredLatchApproveStore','0',('Bắt buộc duyệt hồ sơ bệnh án mới hiển thị ở màn hình tủ bệnh án hay không.' || CHR(13) || CHR(10) ||
' 1: Bắt buộc.' || CHR(13) || CHR(10) ||
' 0: Không bắt buộc.' || CHR(13) || CHR(10)
),'HIS.Desktop.Plugins.MedicalStoreV2');


UPDATE HIS_CONFIG SET DESCRIPTION = ('Hiển thị sắp xếp thứ tự thuốc trong tờ điều trị theo nhóm thuốc và đường dùng hay không' || CHR(13) || CHR(10) ||
'- 0: Không sắp xếp' || CHR(13) || CHR(10) ||
'- 1: Sắp xếp') WHERE KEY = 'HIS.Desktop.Plugins.TrackingPrint.IsOrderByType';

UPDATE HIS_CONFIG SET DESCRIPTION = ('1: Tự động hiển thị màn hình nhập thông tin chuyển tuyến trong trường hợp bệnh nhân có nhập loại đúng tuyến là "Hẹn khám".' || CHR(13) || CHR(10) ||
'- 0: Không tự động.') WHERE KEY = 'HIS.Desktop.Plugins.Register.IsAutoShowTransferFormInCaseOfAppointment';


commit;