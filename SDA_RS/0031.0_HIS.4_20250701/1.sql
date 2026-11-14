UPDATE SDA_CONFIG_APP SET DESCRIPTION =  
'Option: có sử dụng gõ tắt hay không. Đặt 1 là sử dụng gõ tắt của tôi tạo hoặc được chia sẻ, đặt 2 là sử dụng gõ tắt của tôi tạo, khác 1, 2 là không sử dụng'
WHERE KEY = 'CONFIG_KEY__HIS_IS_USE_SHORTCUT_REPLACE_KEY';
COMMIT;