ALTER TABLE HIS_TEST_INDEX ADD (
  COMMON_CODE VARCHAR2(50 CHAR),
  HL7_CODE    VARCHAR2(50 CHAR)
);

COMMENT ON COLUMN HIS_TEST_INDEX.COMMON_CODE IS 'Ma chi so xet nghiem theo danh muc dung chung - gui truong MaDungChung khi lien thong';
COMMENT ON COLUMN HIS_TEST_INDEX.HL7_CODE    IS 'Ma chi so theo chuan HL7 - dung khi trao doi ban tin HL7 voi may xet nghiem va he thong ngoai';

COMMIT;