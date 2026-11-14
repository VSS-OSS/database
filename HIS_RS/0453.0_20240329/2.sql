ALTER TABLE HIS_HIV_TREATMENT 
ADD (REGIMEN_HIV_REASON NUMBER(19) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (REGIMEN_HIV_DATE NUMBER(14) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (GROUP_PATIENT NUMBER(19) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (CLINICAL_STAGE NUMBER(19) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (TUBERCULOSIS_TREATMENT_RESULT NUMBER(19) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (TUBERCULOSIS_SCREENING NUMBER(19) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (ARV_PATIENT_BEGIN_ADDRESS VARCHAR2(5) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (TEST_PLACE_KD VARCHAR2(5) );

ALTER TABLE HIS_HIV_TREATMENT 
ADD (TEST_SAMPLE_PLACE VARCHAR2(5) );

COMMENT ON COLUMN HIS_HIV_TREATMENT.HIV_TREATMENT_CODE IS 'Ma xu tri cua co so y te, trong do: "1": Dieu tri ARV; "2": Dieu tri lao; "3": Du phong lao; "4": Cotrimoxazol; "5": PLTMC; "6": Điều trị viêm gan B; "7": Điều trị viêm gan C; 8: Khác.';

COMMENT ON COLUMN HIS_HIV_TREATMENT.REGIMEN_HIV_REASON IS 'Ma li do chuyen phac do: 1-Thieu thuoc; 2-Tac dung phu; 3-That bai dieu tri; 4-Toi uu hoa phac do; 5-Phac do moi theo huong dan quoc gia; 6-Khac';

COMMENT ON COLUMN HIS_HIV_TREATMENT.REGIMEN_HIV_DATE IS 'ngay chuyen phac do dieu tri';

COMMENT ON COLUMN HIS_HIV_TREATMENT.GROUP_PATIENT IS 'Ma nhom doi tuong: 0-Nguoi su dung ma tuy; 1-Nguoi ban dam; 2-Nguoi co quan he tinh duc dong gioi; 3-Nguoi chuyen doi gioi tinh; 4-Vo chong va thanh vien khac trong gia dinh cung song chung voi nguoi nhiem HIV; vo chong cua doi tuong quy dinh tai cac ma 0 1 2 va ma 3 neu tren; 5-Nguoi co quan he tinh duc voi nguoi nhiem HIV; 6-Nguoi mac cac benh lay truyen qua duong tinh duc; 7-Nguoi di bien dong; 8-Nguoi mac benh lao; 9-Nguoi co trieu chung lam sang nghi ngo nhiem HIV; 10-Pham nhan nguoi bi tam giam trai vien co so giao duc bat buoc hoc sinh truong giao duong hoc vien co so cai nghien ma tuy; 11-Cac doi tuong khac';

COMMENT ON COLUMN HIS_HIV_TREATMENT.CLINICAL_STAGE IS 'Ma giai doan lam sang: 1-Giai doan I; 2-Giai doan II; 3-Giai doan III; 4-Giai doan IV;';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TUBERCULOSIS_TREATMENT_RESULT IS 'Ma ket qua dieu tri lao dieu tri lao tiem an: 1-Dang dieu tri; 2-Hoan thanh; 3-That bai; 4-Tu vong; 5-Bo dieu tri; 6-Ngung dieu tri ghi ro ly do; 7-Khong danh gia';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TUBERCULOSIS_SCREENING IS 'Ma cac phuong phap sang loc lao duoc thuc hien: 1-Khong sang loc; 2-Sang loc trieu chung; 3-Chup X quang phoi; 4-Xet nghiem Protein phan ung C';

COMMENT ON COLUMN HIS_HIV_TREATMENT.ARV_PATIENT_BEGIN_ADDRESS IS 'Ma co so KBCB dau tien noi nguoi benh nhan thuoc ARV trong chuong trinh cham soc va dieu tri duoc ghi trong ho so benh an cua nguoi benh do co quan co tham quyen cap';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_PLACE_KD IS 'Ma co so KBCB noi nguoi benh lam xet nghiem khang dinh HIV do co quan co tham quyen cap';

COMMENT ON COLUMN HIS_HIV_TREATMENT.TEST_SAMPLE_PLACE IS 'Ma co so KBCB noi lay mau mau xet nghiem HIV do co quan co tham quyen cap';

CREATE OR REPLACE VIEW V_HIS_HIV_TREATMENT
AS SELECT HITR.*,
TREA.PATIENT_ID, TREA.IN_TIME
FROM
HIS_HIV_TREATMENT HITR
JOIN HIS_TREATMENT TREA ON TREA.ID = HITR.TREATMENT_ID;

ALTER VIEW V_HIS_HIV_TREATMENT
ADD CONSTRAINT V_HIS_HIV_TREATMENT_ PRIMARY KEY 
(
  ID 
)
DISABLE;
