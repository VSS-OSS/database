INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT_END_TYPE.TREATMENT_END_TYPE_CODE.DEFAULT_OF_AUTO_END', null, 
'Cấu hình mã loại ra viện trong trường hợp tự động kết thúc điều trị.' || CHR(13) || CHR(10) ||
'Không cho phép cấu hình loại ra viện là tử vong, hẹn khám lại, chuyển viện.'
, null);
COMMIT;