-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/8.sql (r13191, dieplv1, Dec 05)
-- 60759: Gioi han va phan quyen huy duyet, huy thuc xuat, huy thuc nhap phieu cua thang da qua (MOS doc o HisMediStockCFG)
-- Luu y: giu nguyen FROM DUAL, CONFIG_CODE lay max + 1 bang subquery (khong doi sang FROM HIS_CONFIG)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE, IS_DELETE)
SELECT 'MOS.HIS_MEDI_STOCK.RESTRICT_CANCEL_PAST_MONTH_SLIP', '0',
'Giới hạn hủy duyệt, hủy thực xuất, hủy thực nhập phiếu của tháng đã qua.' || CHR(13) || CHR(10) ||
'1: Bật. Phiếu có ngày duyệt, thực xuất, thực nhập trước 00:00 ngày 01 của tháng hiện tại chỉ tài khoản quản trị hoặc có quyền nút HIS000066 mới hủy được, bắt buộc nhập lý do, mỗi lần hủy ghi nhật ký tác động "Điều chỉnh phiếu của tháng đã qua". Phiếu đã nằm trong kỳ kiểm kê vẫn bị khóa với mọi tài khoản.' || CHR(13) || CHR(10) ||
'Khác 1: Tắt, giữ nguyên như hiện tại.',
(SELECT LPAD(TO_CHAR(NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(CONFIG_CODE, '^\d+$'))), 0) + 1), 5, '0') FROM HIS_CONFIG),
'', 1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_MEDI_STOCK.RESTRICT_CANCEL_PAST_MONTH_SLIP');

COMMIT;
