update his_config set config_code = '01012' where key = 'MOS.EPAYMENT.KIOSK_PAYMENT_OPTION';

update his_config set config_code = '01013' where key = 'HIS.Desktop.Plugins.ExpMestChmsCreate.OddPolicyOption';

update his_config set config_code = '01014' where key = 'MOS.HIS_SERE_SERV_EXT.AUTO_GATHER_DATA_SURG.DAY';

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE)
select 'MOS.HIS_SERE_SERV_EXT.AUTO_GATHER_DATA_SURG.DAY','','',
'- Cấu hình ngày tự động Lấy dữ liệu,Hưởng chi phí thực hiện PTTT/CLS. ','HIS.Desktop.Plugins.SurgTreatmentList','01014'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV_EXT.AUTO_GATHER_DATA_SURG.DAY');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.KIOSK.AUTO_REQUIRE_FEE_INCASE_OF_EXAM_HAS_ATTACHMENT', '0', 
'Tự động bỏ tích thu sau với các dịch vụ khám có dịch vụ đi kèm trong trường hợp đăng ký tại ki-ốt'|| CHR(13) || CHR(10) ||
'- 1: Tự động bỏ tích' || CHR(13) || CHR(10) ||
'- 0:Không tự động. Luôn lưu theo giá trị mà người dùng chọn', '01015',  'HIS.Desktop.Plugins.RegisterExamKiosk'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.KIOSK.AUTO_REQUIRE_FEE_INCASE_OF_EXAM_HAS_ATTACHMENT');