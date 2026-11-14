WHENEVER SQLERROR EXIT FAILURE

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.PayClinicalResult');

update his_config set description = 'Bắt buộc nhập nơi chuyển đến và tên bệnh chính trong trường hợp bệnh nhân đúng tuyến giới thiệu.Giá trị khác hoặc không khai báo: Không bắt buộc.Giá trị 1: Bắt buộc.Giá trị 2:thì bắt buộc cả đúng tuyến hẹn khám cũng phải nhập thông tin chuyển tuyến'  where key = 'HIS.UC.UCHein.IS_OBLIGATORY_TRANFER_MEDI_ORG';