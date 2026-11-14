CREATE TABLE HIS_HIV_TREATMENT 
(
  ID NUMBER(19, 0) NOT NULL 
, CREATE_TIME NUMBER(14, 0) 
, MODIFY_TIME NUMBER(14, 0) 
, CREATOR VARCHAR2(50 BYTE) 
, MODIFIER VARCHAR2(50 BYTE) 
, APP_CREATOR VARCHAR2(50 BYTE) 
, APP_MODIFIER VARCHAR2(50 BYTE) 
, IS_ACTIVE NUMBER(2, 0) DEFAULT 1 
, IS_DELETE NUMBER(2, 0) DEFAULT 0 
, GROUP_CODE VARCHAR2(50 BYTE) 
, TREATMENT_ID NUMBER(19, 0) NOT NULL 
, HIV_PATIENT_TYPE NUMBER(1) 
, HIV_PATIENT_STATUS VARCHAR2(18) 
, HIV_TREATMENT_REASON NUMBER(1) 
, HIV_INFECTION_DATE NUMBER(14) 
, ARV_PATIENT_BEGIN NUMBER(14) 
, BEGIN_REGIMEN_HIV_CODE VARCHAR2(20) 
, BEGIN_REGIMEN_LEVEL NUMBER(1) 
, REGIMEN_HIV_CODE VARCHAR2(200) 
, REGIMEN_LEVEL NUMBER(1) 
, TUBERCULOSIS_TREATMENT_TYPE NUMBER(1) 
, TUBERCULOSIS_REGIMEN NUMBER(2) 
, TUBERCULOSIS_TREATMENT_BEGIN NUMBER(14) 
, TUBERCULOSIS_TREATMENT_END NUMBER(14) 
, DATE_OF_PREGNANCY NUMBER(14) 
, CTX_TREATMENT_BEGIN NUMBER(14) 
, TEST_PCR_TIMES NUMBER(1) 
, TEST_PCR_DATE NUMBER(14) 
, TEST_PCR_RESULT_DATE NUMBER(14) 
, TEST_PCR_RESULT NUMBER(1) 
, TEST_PCR_RNA_REASON NUMBER(1) 
, TEST_PCR_RNA_DATE NUMBER(14) 
, TEST_PCR_RNA_RESULT NUMBER(1) 
, TEST_PCR_RNA_RESULT_DATE NUMBER(14) 
, HIV_TREATMENT_CODE NUMBER(1) 
, ARV_TREATMEN_BEGIN NUMBER(14) 
, ARV_TREATMEN_END NUMBER(14) 
, PRESCRIPTION_ARV_DAY NUMBER(3) 
, CONSTRAINT HIS_HIV_TREATMENT_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

CREATE INDEX HIS_HIV_TREATMENT_INDEX1 ON HIS_HIV_TREATMENT (TREATMENT_ID);

ALTER TABLE HIS_HIV_TREATMENT
ADD CONSTRAINT HIS_HIV_TREATMENT_FK1 FOREIGN KEY
(
  TREATMENT_ID 
)
REFERENCES HIS_TREATMENT
(
  ID 
)
ENABLE;

COMMENT ON COLUMN HIS_HIV_TREATMENT.HIV_PATIENT_TYPE IS 'Ma doi tuong den kham, trong do: "1": Nguoi nhiem HIV; "2": Tre phoi nhiem voi HIV; "3": Dieu tri du phong truoc phoi nhiem; "4": Dieu tri du phong sau phoi nhiem; "5": Khac.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.HIV_PATIENT_STATUS IS 'Ghi ma tinh trang cua doi tuong den kham, trong do: "1": Tre duoi 18 thang sinh ra tu me nhiem HIV; "2": Phoi nhiem; "3": Dang dieu tri lao; "4": Co bau; "5": Chuyen da; "6": Sau sinh; "7": Viem gan; "8": Nghien chich ma tuy; "9": Khac. Truong hop doi tuong kham co 2 tinh trang tro len thi cac Ma cach nhau boi dau cham phay “;”. ';

COMMENT ON COLUMN HIS_HIV_TREATMENT.HIV_TREATMENT_REASON IS 'Ma ly do benh nhan dang ky giai doan dieu tri tai co so KBCB, trong do: "1": Benh nhan HIV moi dang ky lan dau; "2": Benh nhan HIV chua dieu tri ARV chuyen toi; "3": Benh nhan HIV da dieu tri ARV chuyen toi; "4": Benh nhan HIV da dieu tri ARV nay dieu tri lai; "5": Benh nhan HIV chua dieu tri ARV dang ky lai.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.HIV_INFECTION_DATE IS 'Thoi diem khang dinh HIV cua nguoi nhiem HIV, dinh dang yyyymmdd000000';

COMMENT ON COLUMN HIS_HIV_TREATMENT.ARV_PATIENT_BEGIN IS 'Thoi diem dau tien nguoi benh nhan thuoc ARV trong chuong trinh cham soc va dieu tri duoc ghi trong ho so benh an cua nguoi benh; dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.BEGIN_REGIMEN_HIV_CODE IS 'Ma phac do dieu tri HIV/AIDS khi bat dau dieu tri ARV theo danh muc ma phac do dieu tri HIV/AIDS.Du lieu ngan cach nhau boi dau cham phay “;”';

COMMENT ON COLUMN HIS_HIV_TREATMENT.BEGIN_REGIMEN_LEVEL IS 'Ma bac cua phac do khi bat dau dieu tri ARV su dung phac do dieu tri la "Khac", trong do: "1": Phac do bac 1; "2": Phac do bac 2; "3": Phac do bac 3.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.REGIMEN_HIV_CODE IS 'Ma phac do dieu tri HIV/AIDS trong dot dieu tri ARV theo danh muc ma phac do dieu tri HIV/AIDS. Du lieu ngan cach nhau boi dau cham phay “;”';

COMMENT ON COLUMN HIS_HIV_TREATMENT.REGIMEN_LEVEL IS 'Ma bac phac do cua dot dieu tri khi phac do dieu tri la “Khac”, trong do: "1": Phac do bac 1; "2": Phac do bac 2; "3": Phac do bac 3.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TUBERCULOSIS_TREATMENT_TYPE IS 'Ma loai dieu tri lao, trong do: "0": Khong dieu tri lao; "1": Dieu tri lao tiem an; "2": Dieu tri lao; "3": Dieu tri lao khang thuoc.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TUBERCULOSIS_REGIMEN IS 'Ma phac do dieu tri benh lao o nguoi nhiem HIV, trong do: "1": Phac do 2RHZE/4RHE; "2": Phac do 2RHZE/4RH; "3": Phac do 2RHZE/10RHE; "4": Phac do 2RHZE/10RH; "5": Phac do khac. Ma phac do dieu tri doi voi benh nhan lao tiem an, trong do: "6": Phac do INH; "7": Phac do 3HP; "8: Phac do 1HP; "9": Phac do 3HR; "10": Phac do 4R; "11": Phac do 6L; "12": Phac do khac.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TUBERCULOSIS_TREATMENT_BEGIN IS 'Thoi diem bat dau dieu tri benh lao hoac lao tiem an tai co so KBCB, dinh dang yyyymmdd000000';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TUBERCULOSIS_TREATMENT_END IS 'Thoi diem ket thuc dieu tri benh lao hoac lao tiem an tai co so KBCB, dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.DATE_OF_PREGNANCY IS 'Thoi diem nhan thong tin mang thai, dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.CTX_TREATMENT_BEGIN IS 'Thoi diem bat dau dieu tri Cotrimoxazol (CTX),  dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_TIMES IS 'Ma lan thuc hien xet nghiem PCR, trong do: "1": lan 1; "2": lan 2; "3": lan 3 (chi ap dung trong lan 1 am tinh va lan 2 duong tinh).';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_DATE IS 'Ngay ma nguoi benh thuc hien xet nghiem PCR, theo dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_RESULT_DATE IS 'Ngay ma nguoi benh co ket qua xet nghiem PCR1, theo dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_RESULT IS 'Ma ket qua xet nghiem PCR1, trong do: "0": Am tinh; "1": Duong tinh.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_RNA_REASON IS 'Ma ly do chi dinh xet nghiem do tai luong vi rut o nguoi benh dang dieu tri ARV, trong do: "1": Thuong quy; "2": Nghi ngo that bai dieu tri; "3": Khac.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_RNA_DATE IS 'Thoi diem lay mau lam xet nghiem tai luong virus, theo dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_RNA_RESULT IS 'Ma ket qua xet nghiem tai luong vi rut HIV, la so luong ban sao vi rut HIV tren 1 ml mau, trong do: "1": Khong phat hien; "2": Duoi 50 ban sao/ml; "3": Tu 50 den duoi 200 ban sao/ml; "4": Tu 200 den 1000 ban sao/ml; "5: Tren 1000 ban sao/ml.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PCR_RNA_RESULT_DATE IS 'Thoi diem co ket qua xet nghiem tai luong virus, theo dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.HIV_TREATMENT_CODE IS 'Ma xu tri cua co so y te, trong do: "1": Dieu tri ARV; "2": Dieu tri lao; "3": Du phong lao; "4": Cotrimoxazol; "5": PLTMC; "6": Dieu tri viem gan; "7": Khac.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.ARV_TREATMEN_BEGIN IS 'Ngay bat dau xu tri cua dot dieu tri ARV, theo dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.ARV_TREATMEN_END IS 'Ngay ket thuc xu tri cua dot dieu tri ARV , theo dinh dang yyyymmdd000000.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.PRESCRIPTION_ARV_DAY IS 'So ngay thuoc ARV duoc cap';
