UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Bắt buộc nhập tờ điều trị đối với bệnh nhân nội trú' || CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập tờ điều trị đối với bệnh nhân nội trú, bệnh nhân cấp cứu' || CHR(13) || CHR(10) ||
'- khác 1,2 thì không bắt  buộc'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.ASSIGN_SERVICES.IS_TRACKING_REQUIRED';

UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Bắt buộc nhập tờ điều trị đối với bệnh nhân nội trú' || CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập tờ điều trị đối với bệnh nhân nội trú, bệnh nhân cấp cứu' || CHR(13) || CHR(10) ||
'- khác 1,2 thì không bắt  buộc'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.PRESCRIPTION.IS_TRACKING_REQUIRED';

COMMIT;