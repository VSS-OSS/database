-- TKT-63: hai khoa cau hinh cua chuc nang gach no tu dong khi BIDV ghi co (BV DK TW Can Tho).
-- Viec nay khong them cot nao: luong ghi co dung cac cot san co cua HIS_TRANS_REQ.
-- Ca hai khoa mac dinh tat: vien khong khai thi giu nguyen hanh vi hien nay,
-- khong anh huong vien khac.
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TRANSACTION.QR_PAYMENT.AUTO_CREDIT_MODE', '',
'Gạch nợ tự động khi ngân hàng báo đã ghi có tiền quét mã QR (BIDV).' || CHR(13) || CHR(10) ||
'1: Bật. Ngân hàng gọi API thông báo ghi có, HIS lập biên lai ngay. Lập biên lai thất bại thì tiền VẪN ở lại viện, giao dịch chuyển sang "Tiền đã về chưa gạch nợ" để kế toán xử lý tay tại màn Danh sách QR (hai nút Gạch nợ tay / Đã hoàn tiền). Màn Danh sách QR hiện thêm ô lọc Trạng thái và ba cột Thời điểm ghi có, Lý do chưa gạch nợ, Người xử lý.' || CHR(13) || CHR(10) ||
'Khác 1 (mặc định): giữ nguyên như hiện nay — lập biên lai thất bại thì trả mã lỗi cho ngân hàng, ngân hàng hoàn tiền cho người bệnh, đối soát tay 5-7 ngày.', '01523', 'HIS.Desktop.Plugins.HisTransReqList,HIS.Desktop.Plugins.CreateTransReqQR'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANSACTION.QR_PAYMENT.AUTO_CREDIT_MODE');

COMMIT;

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TRANS_REQ.QR_PAYMENT.HOLD_MINUTES', '',
'Thời gian giữ chỗ phần tiền khi người bệnh đang quét mã QR (phút). Chỉ có tác dụng khi khóa MOS.HIS_TRANSACTION.QR_PAYMENT.AUTO_CREDIT_MODE = 1.' || CHR(13) || CHR(10) ||
'Trong khoảng thời gian này, thu ngân không lập được biên lai tiền mặt cho phần tiền đang chờ — tránh thu hai lần khi tiền ngân hàng đang trên đường về.' || CHR(13) || CHR(10) ||
'Để trống hoặc <= 0: dùng mặc định 15 phút.', '01525', 'HIS.Desktop.Plugins.HisTransReqList,HIS.Desktop.Plugins.CreateTransReqQR'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANS_REQ.QR_PAYMENT.HOLD_MINUTES');

COMMIT;
