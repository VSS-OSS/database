-- ============ TKT-63: Gach no tu dong khi BIDV ghi co (BV DK TW Can Tho) ============
-- Luong moi: BIDV da tru tien nguoi benh TRUOC khi goi sang HIS. HIS tiep nhan lenh ghi co,
-- lap bien lai; neu lap bien lai that bai thi tien VAN o lai vien, giao dich treo cho ke toan
-- xu ly tay thay vi de ngan hang hoan tien.
--
-- Vi sao khong them ban ghi moi vao danh muc HIS_TRANS_REQ_STT:
--   TRANS_REQ_STT_ID la danh muc dung chung moi vien. Them gia tri thu 5 thi man hinh va bao cao
--   cua vien khac gap ma la. Dung cot rieng SETTLE_STT, vien chua bat khoa cau hinh doc ra NULL.
--
-- Thu tu chay: script nay -> deploy MOS.EFMODEL.dll -> deploy MOS.MANAGER.dll, MOS.API.dll,
-- MOS.LibraryMessage.dll. Chay script TRUOC khi cap nhat ung dung.
--
-- Script chay MOT LAN. Chay lai se bao ORA-01430 (cot da ton tai) hoac ORA-00955 (index da
-- ton tai) o buoc (1) va (2) -- bo qua loi do neu chac chan script da chay truoc day; buoc
-- (3) va (4) chay lai duoc nhieu lan.

-- ---------- (1) Them cot vao HIS_TRANS_REQ ----------
ALTER TABLE HIS_TRANS_REQ ADD (CREDIT_TIME NUMBER(14,0));
ALTER TABLE HIS_TRANS_REQ ADD (CREDIT_REF_NO VARCHAR2(100 BYTE));
ALTER TABLE HIS_TRANS_REQ ADD (SETTLE_STT NUMBER(2,0));
ALTER TABLE HIS_TRANS_REQ ADD (UNSETTLED_REASON VARCHAR2(2000 BYTE));
ALTER TABLE HIS_TRANS_REQ ADD (RESOLVE_TIME NUMBER(14,0));
ALTER TABLE HIS_TRANS_REQ ADD (RESOLVER VARCHAR2(50 BYTE));
ALTER TABLE HIS_TRANS_REQ ADD (HOLD_EXPIRE_TIME NUMBER(14,0));

COMMENT ON COLUMN HIS_TRANS_REQ.CREDIT_TIME IS 'Thoi diem BIDV bao da ghi co cho vien (yyyyMMddHHmmss). NULL: chua nhan lenh ghi co';
COMMENT ON COLUMN HIS_TRANS_REQ.CREDIT_REF_NO IS 'Ma giao dich phia ngan hang gui kem lenh ghi co (truong qrTrace). Dung de doi soat voi sao ke ngan hang';
COMMENT ON COLUMN HIS_TRANS_REQ.SETTLE_STT IS 'Trang thai gach no sau khi tien da ve. NULL: khong thuoc luong ghi co tu dong; 1: tien da ve chua gach no; 2: da gach no (tu dong hoac tay); 3: da hoan tien cho nguoi benh';
COMMENT ON COLUMN HIS_TRANS_REQ.UNSETTLED_REASON IS 'Ly do chua gach no duoc (loi khi lap bien lai). Chi co nghia khi SETTLE_STT = 1';
COMMENT ON COLUMN HIS_TRANS_REQ.RESOLVE_TIME IS 'Thoi diem ke toan xu ly giao dich treo (yyyyMMddHHmmss)';
COMMENT ON COLUMN HIS_TRANS_REQ.RESOLVER IS 'Tai khoan ke toan xu ly giao dich treo';
COMMENT ON COLUMN HIS_TRANS_REQ.HOLD_EXPIRE_TIME IS 'Han giu cho phan tien dang cho nguoi benh quet ma QR (yyyyMMddHHmmss). Trong khoang nay thu ngan khong thu duoc tien mat cho ho so, tranh thu hai lan. NULL: khong giu cho';

-- ---------- (2) Index cho bo loc trang thai gach no ----------
-- Man Danh sach QR loc SETTLE_STT = 1 de ke toan mo ra la thay viec. Bang HIS_TRANS_REQ lon dan
-- theo so luot quet ma, khong co index thi loc nay full scan.
CREATE INDEX HIS_TRANS_REQ_INDEX14 ON HIS_TRANS_REQ (SETTLE_STT, CREATE_TIME) ONLINE;

-- ---------- (3) Tao lai view V_HIS_TRANS_REQ ----------
-- BAT BUOC. View khai bang TRANR.*, nhung Oracle khai trien dau sao thanh danh sach cot co dinh
-- ngay luc tao view: 7 cot them o buoc (1) KHONG tu vao view. Phai CREATE OR REPLACE de Oracle
-- khai trien lai. Giu nguyen TRANR.* nhu dinh nghia goc, khong liet ke cot cung: moi vien co tap
-- cot khac nhau, liet ke cung thi vien nao thieu cot la script hong.
CREATE OR REPLACE VIEW V_HIS_TRANS_REQ
AS SELECT TRANR.*,
ROOM.DEPARTMENT_NAME,ROOM.DEPARTMENT_CODE,ROOM.ROOM_NAME,ROOM.ROOM_CODE,ROOM.ROOM_TYPE_NAME,ROOM.ROOM_TYPE_CODE,
TRANS.TRANSACTION_CODE
FROM HIS_TRANS_REQ TRANR
LEFT JOIN V_HIS_ROOM ROOM ON ROOM.ID = TRANR.REQUEST_ROOM_ID
LEFT JOIN HIS_TRANSACTION TRANS ON TRANS.TRANS_REQ_ID = TRANR.ID;

-- ---------- (4) Hai khoa cau hinh ----------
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
