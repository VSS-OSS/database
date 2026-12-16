-- Viec TK-162: BVNTP - thanh toan 2 so, tien thuoc va vat tu y te LUON vao so bien lai,
-- khong nhay sang so hoa don dich vu du dong do mang doi tuong thanh toan khac BHYT/Thu phi
-- (Dich vu, ma 07, ma 11...) hay co doi tuong phu thu.
-- Mac dinh 0 = giu nguyen hanh vi hien tai, vien khac khong bi anh huong.
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_TRANSACTION.BILL_TWO_BOOK.MEDICINE_MATERIAL_ALWAYS_RECIEPT',
       '0',
       '0',
       'Thanh toán 2 sổ: tiền thuốc và vật tư y tế luôn thu ở sổ biên lai (viện phí), không tách sang sổ hóa đơn dịch vụ' || CHR(13) || CHR(10) ||
       '- 1: Dòng chi phí là thuốc hoặc vật tư thì toàn bộ số tiền bệnh nhân phải trả vào sổ biên lai, số hóa đơn dịch vụ = 0, áp dụng cho mọi đối tượng thanh toán và cả dòng có phụ thu. Máu, khám, kỹ thuật, giường và các dịch vụ khác vẫn chia sổ theo MOS.HIS_TRANSACTION.BILL_TWO_BOOK.OPTION như cũ. Dòng thuốc đã thu ở sổ hóa đơn trước khi bật khóa không bị đòi thu lại ở sổ biên lai' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Chia sổ hoàn toàn theo MOS.HIS_TRANSACTION.BILL_TWO_BOOK.OPTION' || CHR(13) || CHR(10) ||
       'Lưu ý: chỉ áp dụng cho giao dịch tạo sau khi bật khóa; biên lai, hóa đơn đã phát hành không đổi. Backend MOS và bản HIS phải cập nhật cùng đợt, lệch là giao dịch bị từ chối',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.TransactionBillTwoInOne',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANSACTION.BILL_TWO_BOOK.MEDICINE_MATERIAL_ALWAYS_RECIEPT');
COMMIT;
