-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/14.sql (r13191, dieplv1, Dec 05)
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.PACS.SEND_DHST_OPTION',
       '',
       '',
       'Gửi kèm chỉ số sinh tồn trong bản tin chỉ định chẩn đoán hình ảnh gửi PACS (chiều cao, cân nặng, BMI, diện tích da, mạch, nhiệt độ, huyết áp, nhịp thở, SpO2, vòng ngực, vòng bụng, đường máu mao mạch, O2, FiO2, GCS, mức độ ý thức, AVPU). 1: gửi kèm; y lệnh diện khám lấy lần đo gần nhất của hồ sơ, y lệnh diện điều trị (ngoại trú, nội trú, ban ngày, ngoại trú mãn tính) lấy từ tờ điều trị sớm nhất tại khoa chỉ định có nhập chỉ số đó. PACS HL7: thêm đoạn OBX sau OBR; PACS FHIR (Bách Khoa): thêm Observation; PACS Vietsens, Carestream: thêm trường (ChieuCao, CanNang, BMI, Mach, NhietDo, HuyetAp...). Khác 1: bản tin như cũ.',
       '01521',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PACS.SEND_DHST_OPTION');
COMMIT;
