update his_config set description = 'Khi kết thúc điều trị với bệnh nhân điều trị nội trú có check đã chỉ định giường hoặc số ngày giường khác với số ngày điều trị hay không? '|| CHR(13) || CHR(10) ||
'0 - Không kiểm tra. ' || CHR(13) || CHR(10) ||
'1 - Kiểm tra và đưa ra cảnh báo.' || CHR(13) || CHR(10) ||
'2- Kiểm tra và đưa ra thông báo chặn.'  where key ='HIS.DESKTOP.TREATMENT_FINISH.CHECK_ASSIGN_SERVICE_BED';