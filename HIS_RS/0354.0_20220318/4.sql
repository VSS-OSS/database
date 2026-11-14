INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Tracking.DoNotShowExpendMaterial','','','Cấu hình in tờ điều trị không hiển thị vật tư hao phí.' || CHR(13) || CHR(10) || 
' 1: Không hiển thị' || CHR(13) || CHR(10) || 
'Khác 1: Hiển thị',
'HIS.Desktop.Plugins.TrackingCreate,HIS.Desktop.Plugins.HisTrackingList');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.SERVICE_FINISH_TIME_MUST_BE_LESS_THAN_OUT_TIME_OPTION','','','Cấu hình thời gian kết thúc của dịch vụ bắt buộc phải nhỏ hơn thời gian ra viện.' || CHR(13) || CHR(10) || 
'1: Bắt buộc thời gian kết thúc dịch vụ cận lâm sàng phải nhỏ hơn thời gian ra viện (chỉ tính đến phút). Không áp dụng với các dịch vụ được khai báo tự động kết thúc theo key cấu hình MOS.HIS_TREATMENT.AUTO_FINISH_SERVICE_REQ.SERVICE_CODE' || CHR(13) || CHR(10) || 
'Khác 1: Không chặn',
null);

COMMIT;