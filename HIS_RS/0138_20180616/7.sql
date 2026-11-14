INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.ROCHE_PATIENT_INFO_FORMAT_OPTION', '1', 'Quy định format gửi thông tin bênh nhân sang hệ thống roche
        1: Sử dụng cho BV Tim Hà Nội
         + Tên BN là Tiếng Việt không có dấu
         + Không gửi các thông tin sau: tên bác sỹ, tỉnh, huyện, xa và số thẻ BHYT
        2: Sử dụng TTYT Thái Bình:
         + Tên BN là Tiếng Việt có dấu
         + Có gửi thêm thông tin: tên bác sỹ, tỉnh, huyện, xa và số thẻ BHYT');
         
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.UC.DHST__REQUIRED_PULSE_BLOOD_PRESSURE','','0',' 1 : Bắt buộc nhập mạch và huyết áp
0: Không bắt buộc');