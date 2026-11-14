INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML2.TINH_LAI_TIEN_BNTT_BNCCT_NGUON_KHAC_OPTION', '',
'Xử lý tính lại tiền  BNTT BNCCT trong XML dựa vào nguồn khác:'|| CHR(13) || CHR(10) ||
'1:Luôn tính lại (không cần kiểm tra điều kiện về IS_APPLIED và loại thẻ BHYT), miễn là có T_NGUONKHAC_CL và T_BNTT > 0' || CHR(13) || CHR(10) ||
'khác 1: Chỉ tính lại khi thỏa mãn điều kiện về MOS.POOR_FUND.IS_APPLIED và loại thẻ BHYT (CN / GD+hộ nghèo),có T_NGUONKHAC_CL và T_BNTT > 0khác 1: Chỉ tính lại khi thỏa mãn điều kiện về MOS.POOR_FUND.IS_APPLIED và loại thẻ BHYT (CN / GD+hộ nghèo),có T_NGUONKHAC_CL và T_BNTT > 0', '01292',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML2.TINH_LAI_TIEN_BNTT_BNCCT_NGUON_KHAC_OPTION');
COMMIT;