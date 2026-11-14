UPDATE HIS_CONFIG
    SET
        DESCRIPTION = 'Cấu hình gói tin HL7 khi kết nối PACS có truyền thông tin cơ sở hay không' || CHR(13) || CHR(10) ||
        '- 1: Truyền sang thông tin mã của viện' || CHR(13) || CHR(10) ||
        '- 2: Truyền sang thông tin mã KCBBD của viện' || CHR(13) || CHR(10) ||
        '- Khác 1,2: Không truyền' || CHR(13) || CHR(10) ||
        'Mã cơ sở của phòng yêu cầu và mã cơ sở của phòng xử lý sẽ được truyền vào vị trí MSH-4 và vị trí MSH-6 trong bản tin HL7'
WHERE
    KEY = 'MOS.PACS.IS_SET_BRANCH_CODE';
    
Commit;