INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2','HIS.Desktop.Plugins.HisSuggestedPayment');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2','HIS.Desktop.Plugins.HisSuggestedPaymentList');

--- Bổ sung + Xóa key cấu hình HIS_CONFIG

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST','0','1: Tự động tạo phiếu xuất bán khi kê đơn ngoài kho. 0: Không tự động');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_TRANSACTION.NUM_ORDER.ALLOW_EDIT','0','Có cho phép sửa số hóa đơn giao dịch hay không. 1 - Có, 0 - không. Mặc định không');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ImpMestCreate.CREDIT_ACCOUNT','','Cấu hình nhập thuốc vật tư : Tài khoản có');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ImpMestCreate.DEBIT_ACCOUNT','','Cấu hình nhập thuốc vật tư : Tài khoản nợ');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.TRANSACTION.EXP_MEST_SALE.IS_AUTO_EXPORT','0','có tự động thực xuất sau khi thanh toán phiếu xuất bán hay không. 1 - Có, 0 - Không.');
delete from HIS_CONFIG where key='HIS.Desktop.Plugins.AssignPrescription.DefaultDrugStoreCode';