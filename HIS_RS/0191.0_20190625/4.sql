WHENEVER SQLERROR EXIT FAILURE

DELETE HIS_CONFIG WHERE KEY = 'MOS.BHYT.HCM_POOR_FUND.VCN_ACCEPTED_SERVICE_CODE';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('MOS.HIS_SERVICE_REQ.REQ_USER_MUST_HAVE_DIPLOMA', '0', '1: Bắt buộc người chỉ định y lệnh cho bệnh nhân phải có thông tin chứng chỉ hành nghề (không tính y/c khám, suất ăn, khác)');