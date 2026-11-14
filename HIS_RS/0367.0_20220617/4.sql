INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.BHYT.SECOND_STENT_RATIO_OPTION', '0', 
'Cấu hình tùy chọn tỉ lệ thanh toán đối với stent thứ 2 trong gói vật tư y tế' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Luôn áp tỉ lệ thanh toán là 0.5' || CHR(13) || CHR(10) ||
'- 1: Trong trường hợp thẻ BHYT là thẻ được khai báo trong danh sách "không áp trần với thuốc/vật tư" (khai báo trong cấu hình MOS.BHYT.NO_LIMIT_MEDICINE_MATERIAL_PRICE__PREFIX), và vật tư có check "Không áp trần với thẻ đặc biệt" thì luôn áp theo tỉ lệ đúng tuyến/trái tuyến (100% nếu đúng tuyến, 40% nếu trái tuyến tuyến trung ương, 100% nếu trái tuyến tuyến tỉnh)'
, 'HIS.Web.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.Bordereau');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) SELECT 'MOS.PACS.REQUEST_ROOM.OPTION',
'Tùy chọn gửi thông tin phòng chỉ định sang hệ thống PACS kèm với khoa chỉ định hay không.' || CHR(13) || CHR(10) ||
'- 1: Có' || CHR(13) || CHR(10) ||
'- Khác 1: không.'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PACS.REQUEST_ROOM.OPTION');
COMMIT;