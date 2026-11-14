UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn ký số file XML đẩy cổng BHXH'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc ký số XML130' || CHR(13) || CHR(10) ||
'- 2: Chỉ ký số XML13 và XML14' || CHR(13) || CHR(10) ||
'- Khác 1 và 2: Không bắt buộc ký số'
WHERE KEY = 'MOS.BHXH.XML_SIGN.OPTION';
COMMIT;