-- Ke tieu hao tu dong (xu ly dich vu, api HisServiceReq/ExpPresCreateByConfig): them gia tri 3 cho khoa
-- MOS.HIS_SERE_SERV.AUTO_SET_EXPEND_FOR_AUTO_EXPEND_PRES_OPTION: tick hao phi theo thiet lap "Tu dong hao phi" cua
-- loai thuoc/vat tu (phan hoi BV DH Y Duoc Hoang Anh Gia Lai). Chi cap nhat mo ta, khong doi gia tri dang dat.
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

UPDATE HIS_CONFIG
SET DESCRIPTION = 'Tùy chọn thiết lập hao phí khi tự động kê phiếu thuốc/vật tư tiêu hao khi xử lý (trả kết quả) dịch vụ' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
                  '- 1: Chỉ tick "Hao phí" trong trường hợp đối tượng thanh toán của dịch vụ là BHYT' || CHR(13) || CHR(10) ||
                  '- 2: Luôn tick "Hao phí" với mọi đối tượng thanh toán của dịch vụ' || CHR(13) || CHR(10) ||
                  '- 3: Tick "Hao phí" theo thiết lập "Tự động hao phí" trong Danh sách loại thuốc/vật tư'
WHERE KEY = 'MOS.HIS_SERE_SERV.AUTO_SET_EXPEND_FOR_AUTO_EXPEND_PRES_OPTION'
/
COMMIT
/
