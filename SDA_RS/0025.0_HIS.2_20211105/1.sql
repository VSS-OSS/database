
Insert into SDA_HIDE_CONTROL (APP_CODE,MODULE_LINK,CONTROL_CODE,CONTROL_PATH) values ('HIS','HIS.Desktop.Plugins.RegisterV2','lciPatientClassify','layoutControl2.layoutControlGroup2.layoutControlItem1.layoutControl1.layoutControlGroup1.pnlServiceRoomInfomation.ucPatientRaw1.layoutControl1.layoutControlGroup1.lciPatientClassify');
Insert into SDA_HIDE_CONTROL (APP_CODE,MODULE_LINK,CONTROL_CODE,CONTROL_PATH) values ('HIS','HIS.Desktop.Plugins.RegisterV2','lciWorkPlaceCode','layoutControl2.layoutControlGroup2.layoutControlItem1.layoutControl1.layoutControlGroup1.pnlServiceRoomInfomation.ucPatientRaw1.layoutControl1.layoutControlGroup1.lciWorkPlaceCode');
Insert into SDA_HIDE_CONTROL (APP_CODE,MODULE_LINK,CONTROL_CODE,CONTROL_PATH) values ('HIS','HIS.Desktop.Plugins.RegisterV2','lciWorkPlaceName','layoutControl2.layoutControlGroup2.layoutControlItem1.layoutControl1.layoutControlGroup1.pnlServiceRoomInfomation.ucPatientRaw1.layoutControl1.layoutControlGroup1.lciWorkPlaceName');
Insert into SDA_HIDE_CONTROL (APP_CODE,MODULE_LINK,CONTROL_CODE,CONTROL_PATH) values ('HIS','HIS.Desktop.Plugins.RegisterV2','lciMilitaryRank','layoutControl2.layoutControlGroup2.layoutControlItem1.layoutControl1.layoutControlGroup1.pnlServiceRoomInfomation.ucPatientRaw1.layoutControl1.layoutControlGroup1.lciMilitaryRank');
Insert into SDA_HIDE_CONTROL (APP_CODE,MODULE_LINK,CONTROL_CODE,CONTROL_PATH) values ('HIS','HIS.Desktop.Plugins.RegisterV2','lciPosition','layoutControl2.layoutControlGroup2.layoutControlItem1.layoutControl1.layoutControlGroup1.pnlServiceRoomInfomation.ucPatientRaw1.layoutControl1.layoutControlGroup1.lciPosition');

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, DESCRIPTION, APP_CODE) VALUES ('EMR.OPTION__OTP_VERIFY_LOGIN', '', 'Giá trị = 1: Có sử dụng xác thực otp khi đăng nhập app EMR
Giá trị = 0: Không sử dụng xác thực otp khi đăng nhập app EMR', '001');

Commit;