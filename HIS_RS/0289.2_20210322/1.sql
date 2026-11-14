INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.DO_NOT_ALLOW_PRES_OUT_PATIENT_IN_CASE_OF_HAVING_DEBT', '0', 'Tùy chọn không cho phép kê đơn phòng khám khi hồ sơ đang nợ tiền viện phí'|| CHR(13) || CHR(10) ||
'- 0: Không chặn.'|| CHR(13) || CHR(10) ||
'- 1: Chặn', 'HIS.Desktop.Plugins.AssignPrescriptionPK');

COMMIT;