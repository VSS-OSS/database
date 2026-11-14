INSERT INTO EMR_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, module_links) 
VALUES (
  'EMR.HSM.SIGN_VIN_DIRECT',
  '',
  '= 1: Ky truc tiep qua VIN-HSM SignServer (/api/v2/xml/sign/ivan)' || CHR(13) || CHR(10) || '= 0 hoac khong co: Ky qua API EMR cu (api/EmrSign/SignXmlBhyt)',
  ''
);
commit;
