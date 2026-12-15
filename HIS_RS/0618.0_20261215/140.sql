-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/13.sql (r13191, dieplv1, Dec 05)
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.LIS.DHST_SELECT_OPTION',
       '',
       '',
       'Cách chọn chỉ số sinh tồn trả cho LIS qua API lấy y lệnh xét nghiệm (chiều cao, cân nặng, huyết áp, mạch, nhiệt độ, nhịp thở, BMI, diện tích da, SpO2, vòng ngực, vòng bụng, đường máu mao mạch, O2, FiO2, GCS, mức độ ý thức, AVPU). 1: y lệnh diện điều trị (ngoại trú, nội trú, ban ngày, ngoại trú mãn tính) mỗi chỉ số lấy từ tờ điều trị sớm nhất tại khoa chỉ định có nhập chỉ số đó, chưa có thì để trống; y lệnh diện khám vẫn lấy lần đo gần nhất. Khác 1: mọi y lệnh lấy lần đo gần nhất của hồ sơ có nhập chỉ số đó.',
       '01520',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.LIS.DHST_SELECT_OPTION');
