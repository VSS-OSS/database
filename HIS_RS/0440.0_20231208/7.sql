INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERE_SERV.DO_NOT_RECALC_PRICE_WITH_PAID_SERVICE', '0', 
'- 1: Không thực hiện cập nhật lại giá của các dịch vụ/thuốc/vật tư/máu đã được thanh toán' || CHR(13) || CHR(10) ||
'- Khác 1: Luôn thực hiện cập nhật lại giá của các dịch vụ/thuốc/vật tư/máu (kể cả các dịch vụ/thuốc/vật tư/máu đã được thanh toán)', '01079',  'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.Bordereau,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.HisAssignBlood,HIS.Desktop.Plugins.AssignPaan'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.DO_NOT_RECALC_PRICE_WITH_PAID_SERVICE');