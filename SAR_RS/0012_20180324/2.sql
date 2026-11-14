Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000015','ComboBox_Check(TREATMENT_TYPE_IDs)
Chọn nhiều giá trị trong ComboBox');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000019','Checkbox(true/false)
Một check box trả về "true"/"false"');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000022','ComboBox(TREATMENT_TYPE_ID)
Chọn 1 đối tượng');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000023','ComboBox(ACCOUNT_BOOK_ID)
Chọn 1 giá trị');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000026','ComboBox(CASHIER_LOGINNAME)
Chọn 1 giá trị');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000027','ComboBox(
MEDICINE_TYPE_ID{0}
MATERIAL_TYPE_ID{1}
MEDI_STOCK_ID{2}
)
Chọn thuốc theo cha con khoa phòng
');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000032','2ComboBox("SERVICE_TYPE_ID":{0},"SERVICE_ID":{1})
Nhóm dịch vụ cha có con là lá (SERVICE_TYPE_ID và SERVICE_ID)');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000017','ComboBox(DATETIME)
Chọn tháng năm');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000025','ComboBoxAndGridView(MEDICINE_TYPE_IDs)
Chọn cha con, và chọn nhiều loại trả về 1 list');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000029','TextBox(
MEDICINE_TYPE_ID;
MATERIAL_TYPE_ID;
HEIN_NUMBER_CODE;)
Nhập vào chuỗi');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000031','HeinTreatmentTypeRadio (Ngoại trú, Nội trú, Tất cả)
3 Radio chọn "null"/"false"/"true"');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000018','ComboBox(TIME)
Chọn ngày tháng năm');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000030','Numeric(FROM_NUMBER,TO_NUMBER)
Số từ - đến');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000001','ComboBox(FROM_TIME, TO_TIME)
Chọn thời gian từ - đến');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000005','ComboBox(FROM_HOUR, TO_HOUR)
Chọn giờ từ - đến');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000004','Lọc danh sách con theo danh sách cha');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000003','ComboBox(ROOM_ID;KEY_HEIN_CARD/HEIN_NUMBER_CODE)
chọn phòng(Tất cả) hoặc loại thẻ BHYT');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000002','ComboBox(MEDI_STOCK_ID)
Chọn kho thuộc khoa');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000006','TextBox(TEXT)
Nhập chuỗi ký tự');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000007','Radio("TRUE_FALSE":{0})
Chọn 1 giá trị và trả về "true" hoặc "false"');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000008','GridView(RoomCodes{0}; "DEPARTMENT_IDs":{0},"ROOM_IDs":{1})
Chọn nhiều loại phòng hoặc chọn khoa phòng theo cha - con');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000009','ComboBox(
GENDER,
DEPARTMENT_ID,
EXECUTE_DEPARTMENT_ID,
DEPARTMENT_ROOM_ID,
ICD_GROUP_ID,EXP_MEST_STT_ID,
EXP_MEST_TYPE_ID,
TREATMENT_TYPE_ID,
PATIENT_TYPE_ID,
SERVICE_ID,
BID_ID,
TREATMENT_ID,
TREATMENT_END_TYPE_ID,
REQUEST_DEPARTMENT_ID,
CASHIER_ROOM_ID,
BRANCH_ID,
SERVICE_GROUP_ID,
..........)
Chọn 1 giá trị tùy theo khai báo đầu ra. 
Có chọn người dùng');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000012','4Radio(IMP_EXP_INVENTORY)
chọn "null"/"1"/"2"/"3"');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000013','ComboBox(PATIENT_TYPE_ID)
Chọn 1 đối tượng');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000014','3Radio(OWED_OR_RESIDUAL)
Chọn "null"/"1"/"2"');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000016','GridView(TREATMENT_TYPE_IDs;
MEDI_STOCK_IDS;
MEDI_STOCK_IDs;
EXECUTE_DEPARTMENT_IDS;
EXECUTE_DEPARTMENT_IDs;
ROOM_IDs;
MEDICINE_TYPE_IDs;
REPORT_TYPE_CAT_IDs;
SERVICE_REQ_TYPE_IDs;
PATIENT_TYPE_IDs;
PTTT_GROUP_IDs;
.....)
Danh sách chọn nhiều giá trị');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000021','GridView(DEPARTMENT_CODE ,ROOM_CODE)
Chọn 1 hoặc nhiều trong danh sách và trả về chuỗi mã khoa, mã phòng');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000024','ComboBox(EXP_MEST_TYPE_ID)
Chọn 1 giá trị');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000028','ComboBoxAndRadio(
MEDI_STOCK_PERIOD_ID)
Chọn 1 giá trị');
Insert into SAR_FORM_FIELD (FORM_FIELD_CODE,DESCRIPTION) values ('FTHIS000011','FilterExtra');
