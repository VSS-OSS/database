UPDATE HIS_CONFIG
   SET DESCRIPTION =
'Cấu hình thông tin merchant Vietcombank thanh toán QR. Khai báo dạng JSON.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- CHUẨN VCB ACQUIRER HUB (ACQHUB) - có PartnerCode thì hệ thống chạy chuẩn này ---' || CHR(13) || CHR(10) ||
'PartnerCode (bắt buộc): Mã định danh đối tác do VCB cấp.' || CHR(13) || CHR(10) ||
'MID (bắt buộc): Mã merchant, tối đa 20 ký tự.' || CHR(13) || CHR(10) ||
'TID (bắt buộc): Mã điểm thu, tối đa 15 ký tự.' || CHR(13) || CHR(10) ||
'Channel: Kênh gửi (auditData.channel). Bỏ trống dùng PartnerCode.' || CHR(13) || CHR(10) ||
'ChannelUser: User kênh. Bỏ trống dùng PartnerCode.' || CHR(13) || CHR(10) ||
'ChannelUserBranch: Mã chi nhánh VCB quản lý đối tác.' || CHR(13) || CHR(10) ||
'ChannelIp: IP máy chủ HIS. Bỏ trống hệ thống tự lấy.' || CHR(13) || CHR(10) ||
'BillInfo: Nội dung đưa vào mã QR, tối đa 19 ký tự không dấu. Mặc định "TT Benh vien".' || CHR(13) || CHR(10) ||
'ExpMinutes: Thời gian hiệu lực mã QR (phút). Bỏ trống VCB mặc định 30 ngày - nên khai báo, ví dụ 1440.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- VÍ DỤ ---' || CHR(13) || CHR(10) ||
'{"PartnerCode":"BVABC","MID":"068000000000006","TID":"20077974","Channel":"BVABC","ChannelUser":"BVABC","ChannelUserBranch":"0680","BillInfo":"TT Benh vien","ExpMinutes":"1440"}' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- CHUẨN VCB CŨ (không có PartnerCode) ---' || CHR(13) || CHR(10) ||
'AppId, ServiceCode, MID, QrType, Country, Currency, MasterCode.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- CÁC CẤU HÌNH LIÊN QUAN ---' || CHR(13) || CHR(10) ||
'Thông tin kết nối (URL, client_id, client_secret, checksumKey 2 chiều) khai báo ở Web.config của MOS.API,' || CHR(13) || CHR(10) ||
'nhóm key MOS.MANAGER.Vietcombank.* và MOS.MANAGER.Vietcombank.AcqHub.*, không đặt trong bảng cấu hình này.' || CHR(13) || CHR(10) ||
'URL nhận báo có đăng ký với VCB: https://<domain-HIS>/api/HisTransReq/QrPaymentVietcombank (POST).'
 WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.VCBInfo';

COMMIT;