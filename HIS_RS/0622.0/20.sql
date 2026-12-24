-- TK-589 (BV Phu San Me Kong): Don dat hang nha cung cap co gui mail
-- 4 khoa cau hinh, deu mac dinh tat. Khoa quy trinh tat thi 2 man Lap don, Danh sach don
-- va chuc nang gui mail chay dung nhu hien tai, cac vien khac khong bi anh huong.
-- Khong ghi ten vien, tien to kho hay noi dung thu rieng cua vien vao day; vien tu khai khi trien khai.
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION',
       NULL,
       '0',
       'Quy trình đơn đặt hàng nhà cung cấp của bộ phận cung ứng' || CHR(13) || CHR(10) ||
       '- 1: Màn Phiếu đơn đặt hàng nạp toàn bộ mặt hàng của kho kèm dự trù, định mức, tồn kho, SL xuất; có Ngày đặt mua, Người đặt mua, Ghi chú đơn, cột Khẩn, Thầu, Ghi chú dòng. Mã đơn sinh theo tiền tố kho. Gửi mail được cả đơn nháp, gửi xong tự chuyển Đã đặt mua. Có Sửa lại đơn, Thay đổi đơn mua hàng, Nhật ký gửi mail' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Như hiện tại',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.SupplyOrderCreate,HIS.Desktop.Plugins.SupplyOrderList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SUPPLY_ORDER.CODE_PREFIXES',
       NULL,
       NULL,
       'Tiền tố mã đơn đặt hàng theo mã kho, dùng khi bật khóa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION' || CHR(13) || CHR(10) ||
       'Dạng MÃKHO:TIỀNTỐ, nhiều kho cách nhau dấu phẩy, ví dụ KTH_NGT:NGT,KTH_NTR:NTR' || CHR(13) || CHR(10) ||
       'Mã đơn sinh ra có dạng TIỀNTỐ + DH - MMYY - số thứ tự 4 chữ số, ví dụ NGTDH-1226-0093. Số thứ tự tăng theo từng tháng và từng tiền tố, theo giờ máy chủ lúc lưu phiếu lần đầu' || CHR(13) || CHR(10) ||
       'Tiền tố được đổi thành chữ hoa khi sinh mã. Kho không khai trong khóa này thì mã đơn vẫn là số 10 chữ số như cũ',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.SupplyOrderCreate,HIS.Desktop.Plugins.SupplyOrderList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SUPPLY_ORDER.CODE_PREFIXES')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SUPPLY_ORDER.MAIL_SUBJECT',
       NULL,
       NULL,
       'Mẫu tiêu đề thư gửi đơn đặt hàng cho nhà cung cấp, dùng khi bật khóa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION' || CHR(13) || CHR(10) ||
       'Từ khóa thay được: {NHA_CUNG_CAP}, {MA_DON}, {KHO}, {NGAY_DAT}' || CHR(13) || CHR(10) ||
       'Ví dụ: ĐƠN ĐẶT HÀNG ABC - {NHA_CUNG_CAP}' || CHR(13) || CHR(10) ||
       'Để trống: dùng mẫu tiêu đề cố định đang có. Người gửi vẫn sửa được trước khi gửi',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.SupplyOrderCreate,HIS.Desktop.Plugins.SupplyOrderList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SUPPLY_ORDER.MAIL_SUBJECT')
/

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SUPPLY_ORDER.MAIL_BODY',
       NULL,
       NULL,
       'Mẫu nội dung thư gửi đơn đặt hàng cho nhà cung cấp, viết bằng HTML liền một dòng, dùng khi bật khóa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION' || CHR(13) || CHR(10) ||
       'Từ khóa thay được: {NHA_CUNG_CAP}, {MA_DON}, {KHO}, {NGAY_DAT}' || CHR(13) || CHR(10) ||
       'Ví dụ: <p>Kính gửi: Quý công ty {NHA_CUNG_CAP}</p><p>Đề nghị Quý Công ty cung cấp các mặt hàng theo đơn {MA_DON}: xem file đính kèm.</p>' || CHR(13) || CHR(10) ||
       'Điều khoản yêu cầu nhà cung cấp phản hồi trong 3 giờ nên ghi rõ là trong giờ hành chính' || CHR(13) || CHR(10) ||
       'Để trống: dùng mẫu nội dung cố định đang có. Người gửi vẫn sửa được trước khi gửi',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.SupplyOrderCreate,HIS.Desktop.Plugins.SupplyOrderList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SUPPLY_ORDER.MAIL_BODY')
/

COMMIT
/
