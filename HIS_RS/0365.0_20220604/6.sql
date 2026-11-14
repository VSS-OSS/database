update his_config set 
description =  
'- 1: Bệnh phụ của hồ sơ luôn lấy theo trường "Bệnh phụ" ở màn hình "Xử lý khám"'|| CHR(13) || CHR(10) || 
'- 2 : Chẩn đoán phụ của hồ sơ điều trị sẽ được tổng hợp từ các chẩn đoán phụ, chẩn đoán chính của tất cả các y lệnh Khám và không chứa chẩn đoán chính của hồ sơ điều trị'|| CHR(13) || CHR(10) ||
'- Khác 1,2: Chẩn đoán phụ của hồ sơ điều trị sẽ được tổng hợp từ các chẩn đoán phụ, chẩn đoán chính của tất cả các y lệnh và không chứa chẩn đoán chính của hồ sơ điều trị.'
where key = 'MOS.HIS_TREATMENT.IS_USING_EXAM_SUB_ICD_WHEN_FINISH';
commit;