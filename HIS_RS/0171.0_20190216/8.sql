INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_EXP_MEST.OUT_PRES.APPROVE.IS_CHECK_UNPAID','0','Có chặn viện phí khi duyệt đơn phòng khám hay không:
1 - Có chặn.
0 - Không chặn.');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Register.IsCheckExamination','0','Có cảnh báo khi tiếp đón không chọn công khám hay không?
Giá trị 1: có cảnh báo
Giá trị # 1: Không cảnh báo');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('Inventec.Speech.TypeSpeechCFG','0','Thiết lập loại api tạo file voice
1: Sử dụng translate
2: Sử dụng FPT api
khác 2 giá trị trên: sử dụng api cũ.');

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.ImpMestPay');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.PrepareList');