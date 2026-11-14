select * from his_config where KEY = 'MOS.HIS_SEVERE_ILLNESS_INFO.MUST_INPUT_SEVERE_ILLNESS_HOME_CODES';
update his_config set description = 'String, comma-separated mã Loại ra viện. Loại ra viện sẽ được sử dụng trong cấu hình thay vì chọn Loại ra viện cùng với kết quả là "Nặng xin về" để mở ra popup "Thông tin người bệnh nặng xin về". NULL/rỗng = tắt, giữ nguyên hành vi cũ. Ví dụ: "01" hoặc "TLN"
' where key = 'MOS.HIS_SEVERE_ILLNESS_INFO.MUST_INPUT_SEVERE_ILLNESS_HOME_CODES';
commit;