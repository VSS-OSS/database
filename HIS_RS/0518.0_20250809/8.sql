UPDATE HIS_CONFIG
    SET
        DESCRIPTION = 'Cấu hình kết nối hệ thống Pacs:' || CHR(13) || CHR(10) || 
        '0: Không kết nối đến hệ thống Pacs' || CHR(13) || CHR(10) || 
        '1: Kết nối đến hệ thống Pacs của Vietsens' || CHR(13) || CHR(10) || 
        '2: Kết nối đến hệ thống Pacs HL7 V2' || CHR(13) || CHR(10) || 
        '3: Kết nối đến hệ thống Pacs HL7 FHIR R4'
WHERE
    KEY = 'MOS.PACS.INTEGRATE_OPTION';

COMMIT;