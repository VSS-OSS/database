INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS) 
SELECT 
    'HIS.Desktop.AI.ViewChatUrlFormat', 
    '', 
    'Định dạng URL hiển thị lịch sử hỏi bệnh, khai báo dưới theo dạng: https://hisai.onelink.vn/view-chat?login_name=<PERSON_CODE>' || chr(38) || 'app_code=VNT', 
    '01171',  
    ''
FROM DUAL 
WHERE NOT EXISTS (
    SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AI.ViewChatUrlFormat'
);

COMMIT;