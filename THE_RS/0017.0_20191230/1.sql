INSERT INTO "THE_RS"."THE_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('11', 'CCS.Desktop.Plugins.CcsOperator');
INSERT INTO "THE_RS"."THE_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('11', 'THE.Desktop.Plugins.RegistrationExamination');
-----------------
INSERT INTO THE_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('COS.COS_POEPLE.IS_NOT_ALLOW_DUPLICATE_PHONE','0','Có cho phép trùng số điện thoại hay không.1 - Không cho phép.0 - Cho phép và có cảnh báo');
INSERT INTO THE_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('THE.THE_DESKTOP.CCC_PUB_SUB.SERVER_INFO','','Cấu hình thông tin server PubSub nhận cuộc gọi tổng đài (Incoming). Định dạng hubName|receivedMessage|domainorip.VD: CcsPubSubHub|SendMessage|http://192.168.1.201:228');