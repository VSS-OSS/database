CREATE TABLE HIS_KSK_SYT_HCM
  ( ID                             NUMBER(19,0) NOT NULL
  , CREATE_TIME                    NUMBER(14,0)
  , MODIFY_TIME                    NUMBER(14,0)
  , CREATOR                        VARCHAR2(50 BYTE)
  , MODIFIER                       VARCHAR2(50 BYTE)
  , APP_CREATOR                    VARCHAR2(50 BYTE)
  , APP_MODIFIER                   VARCHAR2(50 BYTE)
  , IS_ACTIVE                      NUMBER(2,0)
  , IS_DELETE                      NUMBER(2,0)
  , GROUP_CODE                     VARCHAR2(50 BYTE)
  , KSK_OVER_EIGHTEEN_ID           NUMBER(19,0) NOT NULL
  , SYT_EXAM_PLACE_ID              NUMBER(19,0)
  , SYT_PAY_SOURCE_DETAIL_ID       NUMBER(19,0)
  , PAY_SOURCE_OTHER               VARCHAR2(2000 BYTE)
  , IS_REFUSE_OBSTETRIC            NUMBER(2,0)
  , IS_REFUSE_GYNECOLOGY           NUMBER(2,0)
  , IS_EXAM_BY_CONTRACT            NUMBER(2,0)
  , IS_EXAM_NON_GEOGRAPHIC         NUMBER(2,0)
  , EXAM_CIRCULATION_IS_NORMAL     NUMBER(2,0)
  , EXAM_CIRCULATION_PRE_ICD_CODE  VARCHAR2(500 BYTE)
  , EXAM_CIRCULATION_PRE_ICD_NAME  VARCHAR2(4000 BYTE)
  , EXAM_CIRCULATION_ICD_CODE      VARCHAR2(500 BYTE)
  , EXAM_CIRCULATION_ICD_NAME      VARCHAR2(4000 BYTE)
  , EXAM_RESPIRATORY_IS_NORMAL     NUMBER(2,0)
  , EXAM_RESPIRATORY_PRE_ICD_CODE  VARCHAR2(500 BYTE)
  , EXAM_RESPIRATORY_PRE_ICD_NAME  VARCHAR2(4000 BYTE)
  , EXAM_RESPIRATORY_ICD_CODE      VARCHAR2(500 BYTE)
  , EXAM_RESPIRATORY_ICD_NAME      VARCHAR2(4000 BYTE)
  , EXAM_DIGESTION_IS_NORMAL       NUMBER(2,0)
  , EXAM_DIGESTION_PRE_ICD_CODE    VARCHAR2(500 BYTE)
  , EXAM_DIGESTION_PRE_ICD_NAME    VARCHAR2(4000 BYTE)
  , EXAM_DIGESTION_ICD_CODE        VARCHAR2(500 BYTE)
  , EXAM_DIGESTION_ICD_NAME        VARCHAR2(4000 BYTE)
  , EXAM_KIDNEY_URO_IS_NORMAL      NUMBER(2,0)
  , EXAM_KIDNEY_URO_PRE_ICD_CODE   VARCHAR2(500 BYTE)
  , EXAM_KIDNEY_URO_PRE_ICD_NAME   VARCHAR2(4000 BYTE)
  , EXAM_KIDNEY_URO_ICD_CODE       VARCHAR2(500 BYTE)
  , EXAM_KIDNEY_URO_ICD_NAME       VARCHAR2(4000 BYTE)
  , EXAM_OEND_IS_NORMAL            NUMBER(2,0)
  , EXAM_OEND_PRE_ICD_CODE         VARCHAR2(500 BYTE)
  , EXAM_OEND_PRE_ICD_NAME         VARCHAR2(4000 BYTE)
  , EXAM_OEND_ICD_CODE             VARCHAR2(500 BYTE)
  , EXAM_OEND_ICD_NAME             VARCHAR2(4000 BYTE)
  , EXAM_MUSCLE_BONE_IS_NORMAL     NUMBER(2,0)
  , EXAM_MUSCLE_BONE_PRE_ICD_CODE  VARCHAR2(500 BYTE)
  , EXAM_MUSCLE_BONE_PRE_ICD_NAME  VARCHAR2(4000 BYTE)
  , EXAM_MUSCLE_BONE_ICD_CODE      VARCHAR2(500 BYTE)
  , EXAM_MUSCLE_BONE_ICD_NAME      VARCHAR2(4000 BYTE)
  , EXAM_NEUROLOGICAL_IS_NORMAL    NUMBER(2,0)
  , EXAM_NEUROLOGICAL_PRE_ICD_CODE VARCHAR2(500 BYTE)
  , EXAM_NEUROLOGICAL_PRE_ICD_NAME VARCHAR2(4000 BYTE)
  , EXAM_NEUROLOGICAL_ICD_CODE     VARCHAR2(500 BYTE)
  , EXAM_NEUROLOGICAL_ICD_NAME     VARCHAR2(4000 BYTE)
  , EXAM_MENTAL_IS_NORMAL          NUMBER(2,0)
  , EXAM_MENTAL_PRE_ICD_CODE       VARCHAR2(500 BYTE)
  , EXAM_MENTAL_PRE_ICD_NAME       VARCHAR2(4000 BYTE)
  , EXAM_MENTAL_ICD_CODE           VARCHAR2(500 BYTE)
  , EXAM_MENTAL_ICD_NAME           VARCHAR2(4000 BYTE)
  , EXAM_SURGERY_IS_NORMAL         NUMBER(2,0)
  , EXAM_SURGERY_PRE_ICD_CODE      VARCHAR2(500 BYTE)
  , EXAM_SURGERY_PRE_ICD_NAME      VARCHAR2(4000 BYTE)
  , EXAM_SURGERY_ICD_CODE          VARCHAR2(500 BYTE)
  , EXAM_SURGERY_ICD_NAME          VARCHAR2(4000 BYTE)
  , EXAM_DERMATOLOGY_IS_NORMAL     NUMBER(2,0)
  , EXAM_DERMATOLOGY_PRE_ICD_CODE  VARCHAR2(500 BYTE)
  , EXAM_DERMATOLOGY_PRE_ICD_NAME  VARCHAR2(4000 BYTE)
  , EXAM_DERMATOLOGY_ICD_CODE      VARCHAR2(500 BYTE)
  , EXAM_DERMATOLOGY_ICD_NAME      VARCHAR2(4000 BYTE)
  , EXAM_OBSTETRIC_IS_NORMAL       NUMBER(2,0)
  , EXAM_OBSTETRIC_PRE_ICD_CODE    VARCHAR2(500 BYTE)
  , EXAM_OBSTETRIC_PRE_ICD_NAME    VARCHAR2(4000 BYTE)
  , EXAM_OBSTETRIC_ICD_CODE        VARCHAR2(500 BYTE)
  , EXAM_OBSTETRIC_ICD_NAME        VARCHAR2(4000 BYTE)
  , EXAM_GYNECOLOGY_IS_NORMAL      NUMBER(2,0)
  , EXAM_GYNECOLOGY_PRE_ICD_CODE   VARCHAR2(500 BYTE)
  , EXAM_GYNECOLOGY_PRE_ICD_NAME   VARCHAR2(4000 BYTE)
  , EXAM_GYNECOLOGY_ICD_CODE       VARCHAR2(500 BYTE)
  , EXAM_GYNECOLOGY_ICD_NAME       VARCHAR2(4000 BYTE)
  , EXAM_EYE_IS_NORMAL             NUMBER(2,0)
  , EXAM_EYE_PRE_ICD_CODE          VARCHAR2(500 BYTE)
  , EXAM_EYE_PRE_ICD_NAME          VARCHAR2(4000 BYTE)
  , EXAM_EYE_ICD_CODE              VARCHAR2(500 BYTE)
  , EXAM_EYE_ICD_NAME              VARCHAR2(4000 BYTE)
  , EXAM_ENT_IS_NORMAL             NUMBER(2,0)
  , EXAM_ENT_PRE_ICD_CODE          VARCHAR2(500 BYTE)
  , EXAM_ENT_PRE_ICD_NAME          VARCHAR2(4000 BYTE)
  , EXAM_ENT_ICD_CODE              VARCHAR2(500 BYTE)
  , EXAM_ENT_ICD_NAME              VARCHAR2(4000 BYTE)
  , EXAM_STOMATOLOGY_IS_NORMAL     NUMBER(2,0)
  , EXAM_STOMATOLOGY_PRE_ICD_CODE  VARCHAR2(500 BYTE)
  , EXAM_STOMATOLOGY_PRE_ICD_NAME  VARCHAR2(4000 BYTE)
  , EXAM_STOMATOLOGY_ICD_CODE      VARCHAR2(500 BYTE)
  , EXAM_STOMATOLOGY_ICD_NAME      VARCHAR2(4000 BYTE)
  , EXAM_GYNECOLOGY_RANK           NUMBER(19,0)
  , EXAM_GYNECOLOGY_LOGINNAME      VARCHAR2(50 BYTE)
  , EXAM_EYESIGHT_PINHOLE_RIGHT    VARCHAR2(50 BYTE)
  , EXAM_EYESIGHT_PINHOLE_LEFT     VARCHAR2(50 BYTE)
  , EXAM_EYE_SPHERE_RIGHT          VARCHAR2(50 BYTE)
  , EXAM_EYE_SPHERE_LEFT           VARCHAR2(50 BYTE)
  , EXAM_EYE_CYLINDER_RIGHT        VARCHAR2(50 BYTE)
  , EXAM_EYE_CYLINDER_LEFT         VARCHAR2(50 BYTE)
  , EXAM_EYE_AXIS_RIGHT            VARCHAR2(50 BYTE)
  , EXAM_EYE_AXIS_LEFT             VARCHAR2(50 BYTE)
  , TOOTH_18                       NUMBER(19,0)
  , TOOTH_17                       NUMBER(19,0)
  , TOOTH_16                       NUMBER(19,0)
  , TOOTH_15                       NUMBER(19,0)
  , TOOTH_14                       NUMBER(19,0)
  , TOOTH_13                       NUMBER(19,0)
  , TOOTH_12                       NUMBER(19,0)
  , TOOTH_11                       NUMBER(19,0)
  , TOOTH_21                       NUMBER(19,0)
  , TOOTH_22                       NUMBER(19,0)
  , TOOTH_23                       NUMBER(19,0)
  , TOOTH_24                       NUMBER(19,0)
  , TOOTH_25                       NUMBER(19,0)
  , TOOTH_26                       NUMBER(19,0)
  , TOOTH_27                       NUMBER(19,0)
  , TOOTH_28                       NUMBER(19,0)
  , TOOTH_48                       NUMBER(19,0)
  , TOOTH_47                       NUMBER(19,0)
  , TOOTH_46                       NUMBER(19,0)
  , TOOTH_45                       NUMBER(19,0)
  , TOOTH_44                       NUMBER(19,0)
  , TOOTH_43                       NUMBER(19,0)
  , TOOTH_42                       NUMBER(19,0)
  , TOOTH_41                       NUMBER(19,0)
  , TOOTH_31                       NUMBER(19,0)
  , TOOTH_32                       NUMBER(19,0)
  , TOOTH_33                       NUMBER(19,0)
  , TOOTH_34                       NUMBER(19,0)
  , TOOTH_35                       NUMBER(19,0)
  , TOOTH_36                       NUMBER(19,0)
  , TOOTH_37                       NUMBER(19,0)
  , TOOTH_38                       NUMBER(19,0)
  , CONSTRAINT HIS_KSK_SYT_HCM_PK PRIMARY KEY (ID) ENABLE
  , CONSTRAINT HIS_KSK_SYT_HCM_UK1 UNIQUE (KSK_OVER_EIGHTEEN_ID) ENABLE
  );

-- Khoa ngoai toi bang KSK nguoi tu 18 tuoi tro len
ALTER TABLE HIS_KSK_SYT_HCM ADD CONSTRAINT HIS_KSK_SYT_HCM_FK1
  FOREIGN KEY (KSK_OVER_EIGHTEEN_ID) REFERENCES HIS_KSK_OVER_EIGHTEEN (ID) ENABLE;
  
-- ===================== Mo ta cot =====================
COMMENT ON TABLE HIS_KSK_SYT_HCM IS 'Du lieu rieng cua mau phieu M4 - lien thong KSK So Y te TP.HCM';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.ID IS 'Khoa chinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.CREATE_TIME IS 'Thoi diem tao, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.MODIFY_TIME IS 'Thoi diem sua gan nhat, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.CREATOR IS 'Tai khoan tao';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.MODIFIER IS 'Tai khoan sua gan nhat';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.APP_CREATOR IS 'Ung dung tao';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.APP_MODIFIER IS 'Ung dung sua gan nhat';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.IS_ACTIVE IS 'Con hieu luc: 1 = co, 0 = khoa';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.IS_DELETE IS 'Da xoa mem: 1 = da xoa';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.GROUP_CODE IS 'Ma nhom ban ghi';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.KSK_OVER_EIGHTEEN_ID IS 'Khoa ngoai toi bang KSK nguoi tu 18 tuoi tro len. Khoa duy nhat - moi ho so 1 ban ghi';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.SYT_EXAM_PLACE_ID IS 'Dia diem kham - ma dinh danh trong danh muc cua cong SYT TP.HCM';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.SYT_PAY_SOURCE_DETAIL_ID IS 'Hinh thuc chi tra chi tiet - ma dinh danh trong danh muc cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.PAY_SOURCE_OTHER IS 'Nguon chi tra khac, ghi ro';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.IS_REFUSE_OBSTETRIC IS 'Tu choi kham san khoa: 1 = tu choi';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.IS_REFUSE_GYNECOLOGY IS 'Tu choi kham phu khoa: 1 = tu choi';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.IS_EXAM_BY_CONTRACT IS 'Kham theo hop dong: 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.IS_EXAM_NON_GEOGRAPHIC IS 'Kham phi dia gioi: 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_CIRCULATION_IS_NORMAL IS 'Tuan hoan: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_CIRCULATION_PRE_ICD_CODE IS 'Tuan hoan: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_CIRCULATION_PRE_ICD_NAME IS 'Tuan hoan: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_CIRCULATION_ICD_CODE IS 'Tuan hoan: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_CIRCULATION_ICD_NAME IS 'Tuan hoan: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_RESPIRATORY_IS_NORMAL IS 'Ho hap: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_RESPIRATORY_PRE_ICD_CODE IS 'Ho hap: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_RESPIRATORY_PRE_ICD_NAME IS 'Ho hap: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_RESPIRATORY_ICD_CODE IS 'Ho hap: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_RESPIRATORY_ICD_NAME IS 'Ho hap: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DIGESTION_IS_NORMAL IS 'Tieu hoa: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DIGESTION_PRE_ICD_CODE IS 'Tieu hoa: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DIGESTION_PRE_ICD_NAME IS 'Tieu hoa: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DIGESTION_ICD_CODE IS 'Tieu hoa: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DIGESTION_ICD_NAME IS 'Tieu hoa: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_KIDNEY_URO_IS_NORMAL IS 'Than - Tiet nieu: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_KIDNEY_URO_PRE_ICD_CODE IS 'Than - Tiet nieu: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_KIDNEY_URO_PRE_ICD_NAME IS 'Than - Tiet nieu: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_KIDNEY_URO_ICD_CODE IS 'Than - Tiet nieu: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_KIDNEY_URO_ICD_NAME IS 'Than - Tiet nieu: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OEND_IS_NORMAL IS 'Noi tiet: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OEND_PRE_ICD_CODE IS 'Noi tiet: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OEND_PRE_ICD_NAME IS 'Noi tiet: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OEND_ICD_CODE IS 'Noi tiet: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OEND_ICD_NAME IS 'Noi tiet: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MUSCLE_BONE_IS_NORMAL IS 'Co - Xuong - Khop: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MUSCLE_BONE_PRE_ICD_CODE IS 'Co - Xuong - Khop: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MUSCLE_BONE_PRE_ICD_NAME IS 'Co - Xuong - Khop: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MUSCLE_BONE_ICD_CODE IS 'Co - Xuong - Khop: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MUSCLE_BONE_ICD_NAME IS 'Co - Xuong - Khop: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_NEUROLOGICAL_IS_NORMAL IS 'Than kinh: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_NEUROLOGICAL_PRE_ICD_CODE IS 'Than kinh: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_NEUROLOGICAL_PRE_ICD_NAME IS 'Than kinh: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_NEUROLOGICAL_ICD_CODE IS 'Than kinh: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_NEUROLOGICAL_ICD_NAME IS 'Than kinh: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MENTAL_IS_NORMAL IS 'Tam than: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MENTAL_PRE_ICD_CODE IS 'Tam than: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MENTAL_PRE_ICD_NAME IS 'Tam than: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MENTAL_ICD_CODE IS 'Tam than: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_MENTAL_ICD_NAME IS 'Tam than: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_SURGERY_IS_NORMAL IS 'Ngoai khoa: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_SURGERY_PRE_ICD_CODE IS 'Ngoai khoa: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_SURGERY_PRE_ICD_NAME IS 'Ngoai khoa: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_SURGERY_ICD_CODE IS 'Ngoai khoa: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_SURGERY_ICD_NAME IS 'Ngoai khoa: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DERMATOLOGY_IS_NORMAL IS 'Da lieu: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DERMATOLOGY_PRE_ICD_CODE IS 'Da lieu: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DERMATOLOGY_PRE_ICD_NAME IS 'Da lieu: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DERMATOLOGY_ICD_CODE IS 'Da lieu: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_DERMATOLOGY_ICD_NAME IS 'Da lieu: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OBSTETRIC_IS_NORMAL IS 'San khoa: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OBSTETRIC_PRE_ICD_CODE IS 'San khoa: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OBSTETRIC_PRE_ICD_NAME IS 'San khoa: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OBSTETRIC_ICD_CODE IS 'San khoa: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_OBSTETRIC_ICD_NAME IS 'San khoa: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_IS_NORMAL IS 'Phu khoa: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_PRE_ICD_CODE IS 'Phu khoa: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_PRE_ICD_NAME IS 'Phu khoa: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_ICD_CODE IS 'Phu khoa: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_ICD_NAME IS 'Phu khoa: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_IS_NORMAL IS 'Mat: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_PRE_ICD_CODE IS 'Mat: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_PRE_ICD_NAME IS 'Mat: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_ICD_CODE IS 'Mat: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_ICD_NAME IS 'Mat: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_ENT_IS_NORMAL IS 'Tai - Mui - Hong: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_ENT_PRE_ICD_CODE IS 'Tai - Mui - Hong: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_ENT_PRE_ICD_NAME IS 'Tai - Mui - Hong: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_ENT_ICD_CODE IS 'Tai - Mui - Hong: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_ENT_ICD_NAME IS 'Tai - Mui - Hong: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_STOMATOLOGY_IS_NORMAL IS 'Rang - Ham - Mat: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_STOMATOLOGY_PRE_ICD_CODE IS 'Rang - Ham - Mat: DANH SACH ma benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_STOMATOLOGY_PRE_ICD_NAME IS 'Rang - Ham - Mat: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_STOMATOLOGY_ICD_CODE IS 'Rang - Ham - Mat: DANH SACH ma benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_STOMATOLOGY_ICD_NAME IS 'Rang - Ham - Mat: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_RANK IS 'Phan loai suc khoe muc Phu khoa - bang KSK cu chi co 1 bo dung chung cho San phu khoa';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_GYNECOLOGY_LOGINNAME IS 'Nguoi kham muc Phu khoa';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYESIGHT_PINHOLE_RIGHT IS 'Thi luc qua kinh lo - mat phai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYESIGHT_PINHOLE_LEFT IS 'Thi luc qua kinh lo - mat trai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_SPHERE_RIGHT IS 'Do cau - mat phai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_SPHERE_LEFT IS 'Do cau - mat trai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_CYLINDER_RIGHT IS 'Do tru - mat phai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_CYLINDER_LEFT IS 'Do tru - mat trai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_AXIS_RIGHT IS 'Truc - mat phai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.EXAM_EYE_AXIS_LEFT IS 'Truc - mat trai';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_18 IS 'Tinh trang rang so 18 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_17 IS 'Tinh trang rang so 17 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_16 IS 'Tinh trang rang so 16 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_15 IS 'Tinh trang rang so 15 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_14 IS 'Tinh trang rang so 14 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_13 IS 'Tinh trang rang so 13 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_12 IS 'Tinh trang rang so 12 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_11 IS 'Tinh trang rang so 11 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_21 IS 'Tinh trang rang so 21 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_22 IS 'Tinh trang rang so 22 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_23 IS 'Tinh trang rang so 23 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_24 IS 'Tinh trang rang so 24 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_25 IS 'Tinh trang rang so 25 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_26 IS 'Tinh trang rang so 26 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_27 IS 'Tinh trang rang so 27 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_28 IS 'Tinh trang rang so 28 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_48 IS 'Tinh trang rang so 48 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_47 IS 'Tinh trang rang so 47 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_46 IS 'Tinh trang rang so 46 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_45 IS 'Tinh trang rang so 45 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_44 IS 'Tinh trang rang so 44 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_43 IS 'Tinh trang rang so 43 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_42 IS 'Tinh trang rang so 42 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_41 IS 'Tinh trang rang so 41 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_31 IS 'Tinh trang rang so 31 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_32 IS 'Tinh trang rang so 32 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_33 IS 'Tinh trang rang so 33 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_34 IS 'Tinh trang rang so 34 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_35 IS 'Tinh trang rang so 35 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_36 IS 'Tinh trang rang so 36 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_37 IS 'Tinh trang rang so 37 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM.TOOTH_38 IS 'Tinh trang rang so 38 (ma trang thai cua HIS: 1=Binh thuong, 2=Sau, 3=Tram sau lai, 4=Tram tot, 5=Mat do sau, 6=Mat ly do khac, 7=Bit ho ranh, 8=Tru cau implant, 9=Chua moc, 10=Khong ghi nhan)';
