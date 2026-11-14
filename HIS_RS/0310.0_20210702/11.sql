INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.PACS.IS_SET_BRANCH_CODE', '0', 'Cấu hình gói tin HL7 khi kết nối PACS có truyền thông tin cơ sở hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'1: Có truyền, mã cơ sở sẽ được truyền vào vị trí MSH-4 trong bản tin HL7' || CHR(13) || CHR(10) ||
'Khác 1: Không truyền');

--Bat cau hinh nay cho vien Tim
UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'MOS.PACS.IS_SET_BRANCH_CODE' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01919');

COMMIT;