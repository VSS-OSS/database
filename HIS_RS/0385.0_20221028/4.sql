UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Tính số tiền bệnh nhân trả theo mức hưởng mặc định của thẻ (chỉ tính 3 tham số: đầu mã thẻ, tuyến bệnh viện, đúng tuyến hay trái tuyến)' || CHR(13) || CHR(10)||
'- 2: Số tiền bệnh nhân trả luôn tính theo 100% giá của dịch vụ' || CHR(13) || CHR(10)||
'- 3: Tính số tiền bệnh nhân trả theo mức hưởng mặc định của thẻ (chỉ tính 3 tham số: đầu mã thẻ, tuyến bệnh viện, đúng tuyến hay trái tuyến), nhưng không áp dụng cho đối tượng điều trị nội trú' || CHR(13) || CHR(10)||
'- Giá trị khác: Tính theo số tiền bệnh nhân thực tế phải trả tương ứng với dịch vụ'
where KEY = 'HIS_RS.HIS_DEPOSIT.DEFAULT_PRICE_FOR_BHYT_OUT_PATIENT';
