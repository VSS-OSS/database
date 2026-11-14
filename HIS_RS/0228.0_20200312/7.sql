INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_TREATMENT.LOCK_FEE_AFTER_APPROVE_MEDI_RECORD.OPTION','0','1 - Bắt buộc duyệt bệnh án với hồ sơ diện đối tượng khám.
2 - Bắt buộc duyệt bệnh án với hồ sơ diện đối tượng ngoại trú.
3 - Bắt buộc duyệt bệnh án với hồ sơ diện đối tượng điều trị ban ngày
4 - Bắt buộc duyệt bệnh án với hồ sơ diện đối tượng điều trị nội trú.
5 - Bắt buộc duyệt bệnh án với hồ sơ diện đối tượng ngoại trú, điều trị ban ngày, điều trị nội trú.
6 - Bắt buộc duyệt bệnh án với tất cả diện đối tượng
Còn lại - Không bắt buộc','');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.AssignServiceTestSelect','1','Giá trị =1: Chỉ định 1 dịch vụ
Giá trị khác 1: Chỉ định nhiều dịch vụ','');

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('5','HIS.Desktop.Plugins.MedicalStoreV2');