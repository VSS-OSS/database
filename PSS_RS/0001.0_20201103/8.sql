ALTER TABLE PSS_ADDRESS 
ADD (SYSTEM_MOBILE VARCHAR2(500) );

COMMENT ON COLUMN PSS_ADDRESS.SYSTEM_MOBILE IS 'SDT cua cua nguoi phu trach duy tri he thong. Ngan cach bang dau phay.';
