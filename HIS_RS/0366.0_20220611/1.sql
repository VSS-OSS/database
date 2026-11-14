update his_config set 
description =  
'- 1: Tự động điền icd theo quy tắc: Bệnh chính là bệnh chính của y lệnh là khám chính. Bệnh phụ là tất cả bệnh chính, bệnh phụ của tất cả các y lệnh đã chỉ định cho hồ sơ.'|| CHR(13) || CHR(10) || 
'- 2: Tự động điền icd theo quy tắc: Bệnh chính là bệnh chính của y lệnh là khám chính. Chẩn đoán phụ của hồ sơ điều trị sẽ được tổng hợp từ các chẩn đoán phụ, chẩn đoán chính của tất cả các y lệnh Khám và không chứa chẩn đoán chính của hồ sơ điều trị'|| CHR(13) || CHR(10) ||
'- Khác 1,2: Icd lấy theo thông tin người dùng nhập.'
where key = 'MOS.HIS_TREATMENT.AUTO_SET_ICD_WHEN_FINISH_IN_ADDITION_EXAM';
commit;