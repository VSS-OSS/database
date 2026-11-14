INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE)
SELECT 'MOS.HIS_EXP_MEST.SUB_CODE_2.OPTION', '0', '0',
       TO_CLOB('Cấu trúc Mã thứ cấp (2) (EXP_MEST_SUB_CODE_2) sinh khi tạo phiếu xuất.')
       || CHR(13) || CHR(10) || '0 (mặc định): [Mã kho xuất].[YYMMDD].[Mã khoa yêu cầu].[Mã loại xuất].[Số tự tăng trong ngày theo kho xuất - khoa yêu cầu - loại xuất].'
       || CHR(13) || CHR(10) || '1: [Mã kho xuất].[YYMMDD].[Số tự tăng tối thiểu 4 chữ số, liên tục trong ngày theo kho xuất, sang ngày mới bắt đầu lại từ 1]. VD: DB5.261002.0001.'
       || CHR(13) || CHR(10) || '- Chỉ sinh khi tạo mới phiếu; sửa/duyệt/xuất không sinh lại mã. Phiếu xóa không dùng lại số.',
       '01450'
FROM   DUAL
WHERE  NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_EXP_MEST.SUB_CODE_2.OPTION');
COMMIT;