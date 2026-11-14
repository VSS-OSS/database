INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.DO_NOT_ALLOW_TO_PROCESS_EXECUTE_ASSIGNED_SERVICE_REQ_BY_ANOTHER', '0', 
('- 1: Không cho phép người khác thực hiện các y lệnh/yêu cầu khám đã được chỉ định bác sỹ khám/người xử lý.'
|| CHR(13) || CHR(10) ||
'- Khác 1: Cho phép'
)
, 'HIS.Desktop.Plugins.ExecuteRoom');

COMMIT;