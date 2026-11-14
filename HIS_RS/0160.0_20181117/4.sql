UPDATE HIS_SERVICE_REQ R
SET R.IS_SENT_LIS = 1 
WHERE R.IS_SENT_LIS IS NULL 
AND R.SERVICE_REQ_TYPE_ID = 2
AND R.LIS_STT_ID = 1;

UPDATE HIS_SERE_SERV S
SET S.IS_SENT_LIS = 1
WHERE S.TDL_SERVICE_REQ_TYPE_ID = 2
AND EXISTS (SELECT 1 FROM HIS_SERVICE_REQ R WHERE R.IS_SENT_LIS = 1 AND R.ID = S.SERVICE_REQ_ID)
AND S.IS_SENT_LIS IS NULL;



UPDATE HIS_CONFIG SET DESCRIPTION = '1: Bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/điều trị ngoại trú. 2: Chỉ bắt buộc với BN điều trị nội trú. Giá trị khác: Không bắt buộc'
WHERE KEY = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_FINISHING_WITH_STAY_IN_PATIENT';

UPDATE HIS_CONFIG SET DESCRIPTION = '1: Bắt buộc bệnh nhân điều trị nội trú/điều trị ngoại trú phải lĩnh hết thuốc trước khi ra khỏi khoa. 2: Chỉ bắt buộc với BN điều trị nội trú. Giá trị khác: Không bắt buộc'
WHERE KEY = 'MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_OUT_OF_DEPARTMENT_WITH_STAY_IN_PATIENT';