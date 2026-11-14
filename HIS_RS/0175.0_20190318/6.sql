INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('MOS.BHYT.NO_LIMIT_HIGH_HEIN_SERVICE_PRICE__PREFIX', 'CC1,TE1,QN5,CA5,CY5', 'Danh sách các đầu mã thẻ không giới hạn số tiền BHYT chi trả với gói dịch vụ kỹ thuật cao');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('MOS.BHYT.NO_LIMIT_MEDICINE_MATERIAL_PRICE__PREFIX', 'QN5,CA5,CY5', 'Danh sách các đầu mã thẻ không giới hạn trần giá BHYT đối với thuốc, vật tư');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('MOS.HIS_TREATMENT.IS_NOT_ALLOWING_CHANGING_PATIENT_IF_HEIN_CARD_CONFLICT', '1', 'Không cho phép đổi bệnh nhân của hồ sơ điều trị trong trường hợp việc đổi dẫn đến trường hợp 2 bệnh nhân có cùng số thẻ BHYT');

insert into his_room_type_module (room_type_id, module_link) values (3,'HIS.Desktop.Plugins.RegisterV3'); --neu bi loi da ton tai thi bo qua, k sao
