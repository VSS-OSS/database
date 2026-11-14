INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML3.NGAY_KQ_OPTION', '',
'Cấu hình lấy thông tin ở trường NGAY_KQ ở XML3 đối với Vật tư khi xuất XML130'|| CHR(13) || CHR(10) ||
'- 1: Để trống NGAY_KQ với dịch vụ vật tư đi kèm dịch vụ' || CHR(13) || CHR(10) ||
'- khác 1: Lấy theo thời gian kết thúc của y lệnh. Nếu không có  thời gian kết thúc hoặc thời gian kết thúc nhỏ hơn thời gian y lệnh thì ngày kết quả để trống', '01239',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML3.NGAY_KQ_OPTION');
COMMIT;