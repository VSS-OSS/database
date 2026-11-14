UPDATE HIS_CONFIG
    SET
        DESCRIPTION = 'Cấu hình có làm tròn tiền trên hóa đơn điện tử hay không' || CHR(13) || CHR(10) ||
        '- 1: Làm tròn phần "đơn giá" và "thành tiền" của chi tiết dịch vụ.' || CHR(13) || CHR(10) ||
        '- 2: Làm tròn phần "thành tiền" của chi tiết' || CHR(13) || CHR(10) ||
        '- Khác 1,2: Không làm tròn.'
WHERE
    KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.RoundTransactionAmount';
	
UPDATE HIS_CONFIG
    SET
        DESCRIPTION = 'Cấu hình gói tin HL7 khi kết nối PACS có truyền thông tin cơ sở hay không' || CHR(13) || CHR(10) ||
        '- 1: Truyền sang thông tin ID của viện đang chỉ định ' || CHR(13) || CHR(10) ||
        '- 2: Truyền sang thông tin mã KCBBD của viện đang chỉ định' || CHR(13) || CHR(10) ||
        '- Khác 1,2: Không truyền' || CHR(13) || CHR(10) ||
        'Mã cơ sở sẽ được truyền vào vị trí MSH-4 trong bản tin HL7'
WHERE
    KEY = 'MOS.PACS.IS_SET_BRANCH_CODE';
    
Commit;