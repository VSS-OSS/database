WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Register.IsAutoSetOweTypeInCaseOfUsingFund', '0', '1: Tự động xác nhận nợ viện phí trong trường hợp bệnh nhân sử dụng quỹ đồng chi trả khác (vd: bảo hiểm nhân thọ, ...)');