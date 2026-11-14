WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignService.IsAutoCheckPriorityForPrioritizedExam', '1', '1: Tự động tick "ưu tiên" khi chỉ định DVKT đối với bệnh nhân khám "ưu tiên" (được tick "ưu tiên" khi tiếp đón)','HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.IS_USING_OTHER_NUM_ORDER_FOR_PRIORITIZED', '0', '1: Sử dụng dãy STT khác đối với các chỉ định có tick "ưu tiên"','HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan,HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register');

UPDATE HIS_CONFIG SET DEFAULT_VALUE = '1' WHERE KEY = 'HIS.Desktop.Plugins.IsloadIcdFromExamServiceExecute';

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ExpMestSaleCreate.PrintSplitOption', '0', 'Tùy chọn in tách phiếu xuất bán. 0: Không tách. 1:  In tách riêng ra 3 phiếu "Thuốc gây nghiện", "Thuốc hướng thần", "Thuốc thường", "Sản phẩm hỗ trợ". Trong đó: "Thuốc gây nghiện": các thuốc là thuốc nhóm là "gây nghiện", "Thuốc hướng thần": các thuốc là thuốc nhóm là "hướng thần", "Sản phẩm hỗ trợ":các thuốc được check "là thực phẩm chức năng" và các vật tư, "Thuốc thường": các thuốc không thuộc nhóm "gây nghiện", "hướng thần" và cũng ko được check là "thực phẩm chức năng"','HIS.Desktop.Plugins.ExpMestSaleCreate');