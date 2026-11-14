UPDATE HIS_CONFIG SET DESCRIPTION = 
'Tùy chọn chặn xử lý y lệnh đối với các hồ sơ BHYT không phải nội trú:'|| CHR(13) || CHR(10) ||
'- 1: Không chặn nếu hồ sơ là BHYT.'|| CHR(13) || CHR(10) ||
'- 2: Không chặn nếu y lệnh có các dịch vụ đều chỉ định đối tượng thanh toán là BHYT và có số tiền BHYT đồng chi trả lớn hơn 0.'|| CHR(13) || CHR(10) ||
'- 3: Không chặn nếu y lệnh có các dịch vụ đều chỉ định đối tượng thanh toán là BHYT và có số tiền BHYT đồng chi trả lớn hơn 0. Không chặn đối với bệnh nhân điều trị ngoại trú.'|| CHR(13) || CHR(10) ||
'- 4: Chặn xử lý y lệnh nếu y lệnh có số tiền Bệnh nhân phải trả > 0. Không chặn với các trường hợp: diện điều trị nội trú, điều trị ngoại trú, chỉ định (hoặc xử lý) tại khoa cấp cứu hoặc có tick “Thu sau”.'|| CHR(13) || CHR(10) ||
'- Khác: Luôn check chặn.'
where KEY = 'MOS.HIS_SERVICE_REQ.NOT_REQUIRE_FEE_FOR_BHYT';

