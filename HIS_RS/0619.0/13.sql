-- Ke tieu hao tu dong: cap nhat mo ta khoa MOS.HIS_SERE_SERV.AUTO_EXPEND_PRES_PATIENT_TYPE_OPTION theo cach xu ly moi
-- (xet theo doi tuong benh nhan nhu ke tu truc). Chi sua mo ta, khong doi gia tri. Chay lai nhieu lan duoc.
-- Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

UPDATE HIS_CONFIG
   SET DESCRIPTION = 'Đối tượng thanh toán của thuốc/vật tư khi tự động kê tiêu hao lúc xử lý dịch vụ.' || CHR(13) || CHR(10) ||
                     '- 1: Xét theo đối tượng bệnh nhân như kê tủ trực. Bệnh nhân BHYT: thuốc/vật tư đủ thông tin BHYT là BHYT (kể cả khi dịch vụ không phải BHYT, nếu thẻ còn hạn); thuốc/vật tư thiếu thông tin BHYT (không có nhóm BHYT, sai nhóm, thuốc thiếu mã hoạt chất BHYT) của dịch vụ BHYT lấy đối tượng viện phí (MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.HOSPITAL_FEE). Bệnh nhân không phải BHYT: theo đối tượng của dịch vụ.' || CHR(13) || CHR(10) ||
                     '- 2: Như 1, nhưng thuốc/vật tư thiếu thông tin BHYT lấy đối tượng dịch vụ (MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.SERVICE).' || CHR(13) || CHR(10) ||
                     '- Khác 1, 2: Mọi thuốc/vật tư lấy đối tượng của dịch vụ (như hiện tại; thuốc/vật tư thiếu thông tin BHYT làm phiếu tiêu hao không tạo được).'
 WHERE KEY = 'MOS.HIS_SERE_SERV.AUTO_EXPEND_PRES_PATIENT_TYPE_OPTION'
/

COMMIT
/
