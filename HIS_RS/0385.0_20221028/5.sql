INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE) VALUES ('HIS.Desktop.Plugins.ServiceReqList.AutoDeleteEmrDocumentWhenEditReq','','',
'- 1: Cảnh báo và tự động xóa văn bản ký khi sửa y lệnh '  || CHR(13) || CHR(10) ||
'- 0: Không cảnh báo',
'HIS.Desktop.Plugins.ConnectionTest,HIS.Desktop.Plugins.ExecuteRoom,HIS.Desktop.Plugins.ServiceReqList',1006);

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE) VALUES ('MOS.SERVICE_REQ.DO_NOT_ALLOW_PRES_WHEN_INTRUCTION_TIME_OUT_OF_BID_VALID_DATE','','',
'- 1: Không cho phép kê đơn có thời gian y lệnh nằm ngoài khoảng thời gian hiệu lực của thầu '  || CHR(13) || CHR(10) ||
'- 0: Cho phép',
'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.ServiceReqUpdateInstruction',1007);