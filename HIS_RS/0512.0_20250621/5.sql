UPDATE HIS_CONFIG SET DESCRIPTION = 'Định dạng URL hiển thị lịch sử hỏi bệnh, khai báo dưới theo dạng: https://hisai.onelink.vn/view-chat?login_name=<ID>' || chr(38) || 'app_code=VNT'
WHERE KEY = 'HIS.Desktop.AI.ViewChatUrlFormat';
COMMIT;