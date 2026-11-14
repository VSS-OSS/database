INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.GROUP_OPTION', '2', 'Tùy chọn gom nhóm dữ liệu khi tạo hóa đơn đỏ. 1: Tất cả dịch vụ gom thành 1 dòng trên hóa đơn, với nội dung là nội dung được cấu hình sẵn (vd: "Chi phí khám chữa bệnh"). 2: Các dịch vụ gom nhóm theo đối tượng thanh toán (BHYT và không BHYT), với nội dung được bóc tách theo từng loại dịch vụ (vd: "Chi trả (20%): 100000đ (Siêu âm: 20000đ, Thuốc: 80000đ)."), trong trường hợp có nhiều mức hưởng thì tách thành nhiều dòng. 0: Không gom nhóm, mỗi dịch vụ là một dòng trên hóa đơn.');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.GOODS_GROUP_NAME_BHYT', 'Đồng chi trả', 'Tiền tố của tên hàng hóa khi bệnh nhân đồng chi trả BHYT, (trong trường hợp MOS.INVOICE_DETAIL.GROUP_OPTION cấu hình giá trị 2)');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.GOODS_GROUP_NAME_NON_BHYT', 'Chi trả', 'Tiền tố của tên hàng hóa khi bệnh nhân đồng tự trả, (trong trường hợp MOS.INVOICE_DETAIL.GROUP_OPTION cấu hình giá trị 2)');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.GOODS_GROUP_CURRENCY', 'đ', 'Ký hiệu tiền tệ trên hóa đơn');

UPDATE HIS_CONFIG SET VALUE = 1 
WHERE KEY = 'MOS.INVOICE_DETAIL.GROUP_OPTION' 
AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.INVOICE_DETAIL.IS_GROUP' AND (VALUE = 1 OR (VALUE IS NULL AND DEFAULT_VALUE = 1)));

DELETE FROM HIS_CONFIG WHERE KEY = 'MOS.INVOICE_DETAIL.IS_GROUP';
