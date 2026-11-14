UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình với PTTT phát sinh có đối tượng thanh toán không phải BHYT vẫn áp dụng cách tính tiền tương tự như đối với BHYT'  || CHR(13) || CHR(10) ||
'- 1: Dịch vụ cha có đối tượng thanh toán không phải là BHYT' || CHR(13) || CHR(10) ||
'- 2 : Áp dụng với tất cả đối tượng thanh toán của dịch vụ cha'
WHERE KEY = 'MOS.HIS_SERE_SERV.IS_APPLY_ARISING_SURG_PRICE_POLICY_FOR_NON_BHYT';