update his_config set 
description = 
'Có kiểm tra mức tiền cảnh báo nợ viện phí đối với bệnh nhân hay không:'|| CHR(13) || CHR(10) || 
'- 1: Có áp dụng với bệnh nhân Nội trú'|| CHR(13) || CHR(10) || 
'- 2: Có áp dụng với bệnh nhân Khám'|| CHR(13) || CHR(10) ||
'- 3: Có áp dụng với cả bệnh nhân Khám và Nội trú' || CHR(13) || CHR(10) ||
'- Khác 1,2,3: Không kiểm tra'
where key = 'HIS.Desktop.WarningOverTotalPatientPrice__IsCheck';
commit;