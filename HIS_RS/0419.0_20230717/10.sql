UPDATE HIS_CONFIG SET DESCRIPTION = 
'- 1: Chỉ cho phép bác sỹ được phép kê đơn nếu trong đơn có thuốc'|| CHR(13) || CHR(10) ||
'- 2: Chỉ cho phép bác sỹ được phép kê đơn (bao gồm cả thuốc và vật tư)'|| CHR(13) || CHR(10) ||
'- Khác: Không kiểm tra'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.JUST_ALLOW_DOCTOR_PRESCRIPTION';
COMMIT;