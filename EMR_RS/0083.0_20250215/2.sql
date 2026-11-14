UPDATE EMR_CONFIG SET DESCRIPTION =  'Cấu hình khai báo tên folder lưu file văn bản theo các key. Giá trị khai báo theo dạng key các ký tự không thuộc key sẽ giữ nguyên. Lưu ý: Không được sử dụng các ký tự đặc biệt #,%,&,{,},<,>,*,?,/,$,!,'',",:,@,+,`,|,= '|| CHR(13) || CHR(10) ||
'<#TREATMENT_CODE;>: Mã hồ sơ' || CHR(13) || CHR(10) ||
'<#PATIENT_CODE;>: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'<#PATIENT_NAME;>: Tên bệnh nhân dạng tiếng việt không dấu.' || CHR(13) || CHR(10) ||
'<#PATIENT_DOB_SHORT;>: Ngày tháng năm sinh theo định dạng ddMMyyyy' || CHR(13) || CHR(10) ||
'<#IN_DATE;>: Ngày tháng năm vào viện theo định dạng yyyyMMdd' || CHR(13) || CHR(10) ||
'<#IN_MONTH;>: Ngày tháng vào viện theo định dạng yyyyMM'
WHERE KEY = 'EMR.DOCUMENT.SAVE_FOLDER_FORMAT';
COMMIT;