CREATE TABLE HIS_KSK_SYT_HCM_M2
  ( ID                             NUMBER(19,0) NOT NULL
  , CREATE_TIME                    NUMBER(14,0)
  , MODIFY_TIME                    NUMBER(14,0)
  , CREATOR                        VARCHAR2(50 BYTE)
  , MODIFIER                       VARCHAR2(50 BYTE)
  , APP_CREATOR                    VARCHAR2(50 BYTE)
  , APP_MODIFIER                   VARCHAR2(50 BYTE)
  , IS_ACTIVE                      NUMBER(2,0) DEFAULT 1
  , IS_DELETE                      NUMBER(2,0) DEFAULT 0
  , GROUP_CODE                     VARCHAR2(50 BYTE)
  , KSK_UNDER_EIGHTEEN_ID          NUMBER(19,0) NOT NULL
  , SYT_PATIENT_TYPES              VARCHAR2(200 BYTE)
  , SYT_EXAM_PLACE_ID              NUMBER(19,0)
  , SYT_PAYSOURCE_ID               NUMBER(19,0)
  , SYT_PAY_SOURCE_DETAIL_ID       NUMBER(19,0)
  , PAY_SOURCE_OTHER               VARCHAR2(4000 BYTE)
  , IS_GO_TO_SCHOOL                NUMBER(2,0)
  , SCHOOL_ID                      NUMBER(19,0)
  , SCHOOL_NAME                    VARCHAR2(1000 BYTE)
  , SCHOOL_ADDRESS                 VARCHAR2(1000 BYTE)
  , SCHOOL_WARD_ID                 NUMBER(19,0)
  , SCHOOL_WARD_NAME               VARCHAR2(500 BYTE)
  , CLASS_NAME                     VARCHAR2(50 BYTE)
  , GUARDIAN_CCCD                  VARCHAR2(20 BYTE)
  , GUARDIAN_PHONE                 VARCHAR2(20 BYTE)
  , FAMILY_HISTORY_HAS             NUMBER(2,0)
  , OBSTETRIC_IS_NORMAL            NUMBER(2,0)
  , OBSTETRIC_ABNORMAL_IDS         VARCHAR2(200 BYTE)
  , MOTHER_DISEASE                 VARCHAR2(1000 BYTE)
  , PERSONAL_HISTORY_HAS           NUMBER(2,0)
  , PERSONAL_HISTORY_IDS           VARCHAR2(200 BYTE)
  , PERSONAL_HISTORY_ICD           VARCHAR2(500 BYTE)
  , IS_TREATING                    NUMBER(2,0)
  , VACCINATION_JSON               VARCHAR2(4000 BYTE)
  , ADHD_DATE                      NUMBER(14,0)
  , ADHD_JSON                      VARCHAR2(2000 BYTE)
  , ADHD_RESULT                    VARCHAR2(800 BYTE)
  , ADHD_NOTE                      VARCHAR2(800 BYTE)
  , ASD_DATE                       NUMBER(14,0)
  , ASD_JSON                       VARCHAR2(2000 BYTE)
  , ASD_RESULT                     VARCHAR2(800 BYTE)
  , ASD_NOTE                       VARCHAR2(800 BYTE)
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
  , EXAM_OTHER_IS_NORMAL           NUMBER(2,0)
  , EXAM_OTHER_PRE_ICD_CODE        VARCHAR2(500 BYTE)
  , EXAM_OTHER_PRE_ICD_NAME        VARCHAR2(4000 BYTE)
  , EXAM_OTHER_ICD_CODE            VARCHAR2(500 BYTE)
  , EXAM_OTHER_ICD_NAME            VARCHAR2(4000 BYTE)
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
  , SPINE_ID                       NUMBER(19,0)
  , SPINE_KYPHOSIS_ID              NUMBER(19,0)
  , SPINE_SCOLIOSIS_ID             NUMBER(19,0)
  , SPINE_SCOLIOSIS_LEVEL_ID       NUMBER(19,0)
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
  , TOOTH_55                       NUMBER(19,0)
  , TOOTH_54                       NUMBER(19,0)
  , TOOTH_53                       NUMBER(19,0)
  , TOOTH_52                       NUMBER(19,0)
  , TOOTH_51                       NUMBER(19,0)
  , TOOTH_61                       NUMBER(19,0)
  , TOOTH_62                       NUMBER(19,0)
  , TOOTH_63                       NUMBER(19,0)
  , TOOTH_64                       NUMBER(19,0)
  , TOOTH_65                       NUMBER(19,0)
  , TOOTH_85                       NUMBER(19,0)
  , TOOTH_84                       NUMBER(19,0)
  , TOOTH_83                       NUMBER(19,0)
  , TOOTH_82                       NUMBER(19,0)
  , TOOTH_81                       NUMBER(19,0)
  , TOOTH_71                       NUMBER(19,0)
  , TOOTH_72                       NUMBER(19,0)
  , TOOTH_73                       NUMBER(19,0)
  , TOOTH_74                       NUMBER(19,0)
  , TOOTH_75                       NUMBER(19,0)
  , TEST_DATE                      NUMBER(14,0)
  , TEST_UNIT_NAME                 VARCHAR2(800 BYTE)
  , TEST_RESULT                    VARCHAR2(800 BYTE)
  , IMAGING_RESULT                 VARCHAR2(800 BYTE)
  , SYT_SUGGEST_ID                 NUMBER(19,0)
  , SUGGEST_OTHER                  VARCHAR2(2000 BYTE)
  , CONSTRAINT HIS_KSK_SYT_HCM_M2_PK PRIMARY KEY (ID) ENABLE
  , CONSTRAINT HIS_KSK_SYT_HCM_M2_UK1 UNIQUE (KSK_UNDER_EIGHTEEN_ID) ENABLE
  );

ALTER TABLE HIS_KSK_SYT_HCM_M2 ADD CONSTRAINT HIS_KSK_SYT_HCM_M2_FK1
  FOREIGN KEY (KSK_UNDER_EIGHTEEN_ID) REFERENCES HIS_KSK_UNDER_EIGHTEEN (ID) ENABLE;

COMMENT ON TABLE HIS_KSK_SYT_HCM_M2 IS 'Du lieu rieng cua Mau 02 (M2) - KSK tre tu du 6 den duoi 18 tuoi, lien thong cong KSK So Y te TP.HCM';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ID IS 'Khoa chinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.CREATE_TIME IS 'Thoi diem tao, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.MODIFY_TIME IS 'Thoi diem sua gan nhat, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.CREATOR IS 'Tai khoan tao';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.MODIFIER IS 'Tai khoan sua gan nhat';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.APP_CREATOR IS 'Ung dung tao';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.APP_MODIFIER IS 'Ung dung sua gan nhat';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.IS_ACTIVE IS 'Con hieu luc: 1 = co, 0 = khoa';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.IS_DELETE IS 'Da xoa mem: 1 = da xoa';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.GROUP_CODE IS 'Ma nhom ban ghi';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.KSK_UNDER_EIGHTEEN_ID IS 'Khoa ngoai toi bang HIS_KSK_UNDER_EIGHTEEN (ho so KSK duoi 18 tuoi). Khoa duy nhat - moi ho so 1 ban ghi';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SYT_PATIENT_TYPES IS 'Doi tuong kham - danh sach ma dinh danh trong danh muc KSKDK_DoiTuongKham cua cong SYT TP.HCM, ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SYT_EXAM_PLACE_ID IS 'Dia diem kham - ma dinh danh trong danh muc Diadiemkham cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SYT_PAYSOURCE_ID IS 'Hinh thuc chi tra - ma dinh danh trong danh muc M2_HTKhamSucKhoe cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SYT_PAY_SOURCE_DETAIL_ID IS 'Hinh thuc chi tra chi tiet - ma dinh danh trong danh muc M2_HTChiTraKhamSucKhoe cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.PAY_SOURCE_OTHER IS 'Nguon chi tra khac, ghi ro';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.IS_GO_TO_SCHOOL IS 'Tre co di hoc: 1 = co, 0 = khong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SCHOOL_ID IS 'Truong hoc - ma dinh danh trong danh muc TruongHoc cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SCHOOL_NAME IS 'Ten truong luu kem de in';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SCHOOL_ADDRESS IS 'Dia chi truong (chi de in, cong khong nhan)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SCHOOL_WARD_ID IS 'Xa/phuong cua truong - ma dinh danh trong danh muc DiaChiHienTai_XaPhuong cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SCHOOL_WARD_NAME IS 'Ten xa/phuong cua truong luu kem de in';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.CLASS_NAME IS 'Lop';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.GUARDIAN_CCCD IS 'So CCCD cua me hoac nguoi giam ho';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.GUARDIAN_PHONE IS 'So dien thoai cua nguoi giam ho';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.FAMILY_HISTORY_HAS IS 'Tien su gia dinh co nguoi mac benh bam sinh/truyen nhiem: 1 = co, 0 = khong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.OBSTETRIC_IS_NORMAL IS 'Tien su san khoa: 1 = binh thuong, 0 = khong binh thuong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.OBSTETRIC_ABNORMAL_IDS IS 'Tinh trang san khoa khong binh thuong - danh sach ma trong danh muc SanKhoa_GhiChu cua cong, ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.MOTHER_DISEASE IS 'Me bi benh trong thoi ky mang thai (ghi ro)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.PERSONAL_HISTORY_HAS IS 'Tien su benh/tat bam sinh, man tinh cua tre: 1 = co, 0 = khong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.PERSONAL_HISTORY_IDS IS 'Danh sach benh tien su - ma trong danh muc TS_BanThan_MacBenh_DanhSachBenh cua cong, ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.PERSONAL_HISTORY_ICD IS 'Ma ICD (ma cong) benh ban than khac, ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.IS_TREATING IS 'Hien co dang dieu tri: 1 = co, 0 = khong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.VACCINATION_JSON IS 'Tiem chung 23 mui theo Mau 02 (JSON): ma mui, tinh trang (ma cong Tinh_trang_tiem), ngay tiem yyyyMMdd; kem dong cac loai khac';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ADHD_DATE IS 'B1 roi loan giam chu y: ngay danh gia, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ADHD_JSON IS 'B1: 18 cau tra loi (JSON, ma cong RoiLoanGiamChuY_6_18_tuoi)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ADHD_RESULT IS 'B1: ket qua';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ADHD_NOTE IS 'B1: ghi chu';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ASD_DATE IS 'B2 pho tu ky: ngay danh gia, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ASD_JSON IS 'B2: 10 cau tra loi (JSON, ma cong PhoTuKy_6_11_tuoi)';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ASD_RESULT IS 'B2: ket qua';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.ASD_NOTE IS 'B2: ghi chu';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_CIRCULATION_IS_NORMAL IS 'Tuan hoan: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_CIRCULATION_PRE_ICD_CODE IS 'Tuan hoan: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_CIRCULATION_PRE_ICD_NAME IS 'Tuan hoan: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_CIRCULATION_ICD_CODE IS 'Tuan hoan: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_CIRCULATION_ICD_NAME IS 'Tuan hoan: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_RESPIRATORY_IS_NORMAL IS 'Ho hap: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_RESPIRATORY_PRE_ICD_CODE IS 'Ho hap: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_RESPIRATORY_PRE_ICD_NAME IS 'Ho hap: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_RESPIRATORY_ICD_CODE IS 'Ho hap: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_RESPIRATORY_ICD_NAME IS 'Ho hap: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_DIGESTION_IS_NORMAL IS 'Tieu hoa: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_DIGESTION_PRE_ICD_CODE IS 'Tieu hoa: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_DIGESTION_PRE_ICD_NAME IS 'Tieu hoa: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_DIGESTION_ICD_CODE IS 'Tieu hoa: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_DIGESTION_ICD_NAME IS 'Tieu hoa: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_KIDNEY_URO_IS_NORMAL IS 'Than - tiet nieu: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_KIDNEY_URO_PRE_ICD_CODE IS 'Than - tiet nieu: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_KIDNEY_URO_PRE_ICD_NAME IS 'Than - tiet nieu: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_KIDNEY_URO_ICD_CODE IS 'Than - tiet nieu: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_KIDNEY_URO_ICD_NAME IS 'Than - tiet nieu: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_NEUROLOGICAL_IS_NORMAL IS 'Than kinh: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_NEUROLOGICAL_PRE_ICD_CODE IS 'Than kinh: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_NEUROLOGICAL_PRE_ICD_NAME IS 'Than kinh: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_NEUROLOGICAL_ICD_CODE IS 'Than kinh: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_NEUROLOGICAL_ICD_NAME IS 'Than kinh: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_MENTAL_IS_NORMAL IS 'Tam than: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_MENTAL_PRE_ICD_CODE IS 'Tam than: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_MENTAL_PRE_ICD_NAME IS 'Tam than: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_MENTAL_ICD_CODE IS 'Tam than: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_MENTAL_ICD_NAME IS 'Tam than: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_OTHER_IS_NORMAL IS 'Kham lam sang khac: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_OTHER_PRE_ICD_CODE IS 'Kham lam sang khac: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_OTHER_PRE_ICD_NAME IS 'Kham lam sang khac: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_OTHER_ICD_CODE IS 'Kham lam sang khac: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_OTHER_ICD_NAME IS 'Kham lam sang khac: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_EYE_IS_NORMAL IS 'Mat: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_EYE_PRE_ICD_CODE IS 'Mat: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_EYE_PRE_ICD_NAME IS 'Mat: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_EYE_ICD_CODE IS 'Mat: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_EYE_ICD_NAME IS 'Mat: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_ENT_IS_NORMAL IS 'Tai - mui - hong: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_ENT_PRE_ICD_CODE IS 'Tai - mui - hong: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_ENT_PRE_ICD_NAME IS 'Tai - mui - hong: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_ENT_ICD_CODE IS 'Tai - mui - hong: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_ENT_ICD_NAME IS 'Tai - mui - hong: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_STOMATOLOGY_IS_NORMAL IS 'Rang - ham - mat: chua phat hien bat thuong, 1 = co';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_STOMATOLOGY_PRE_ICD_CODE IS 'Rang - ham - mat: DANH SACH ma benh chan doan so bo (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_STOMATOLOGY_PRE_ICD_NAME IS 'Rang - ham - mat: danh sach ten benh chan doan so bo';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_STOMATOLOGY_ICD_CODE IS 'Rang - ham - mat: DANH SACH ma benh chan doan xac dinh (ma cong), ngan cach dau phay';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.EXAM_STOMATOLOGY_ICD_NAME IS 'Rang - ham - mat: danh sach ten benh chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SPINE_ID IS 'Cot song binh thuong/bat thuong - ma trong danh muc CotSong cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SPINE_KYPHOSIS_ID IS 'Cong cot song gu/uon/bet - ma trong danh muc CongCotSong cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SPINE_SCOLIOSIS_ID IS 'Veo cot song chu S/chu C - ma trong danh muc VeoCotSong cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SPINE_SCOLIOSIS_LEVEL_ID IS 'Muc do veo cot song nhe/vua/nang - ma trong danh muc MucDoVeoCotSong cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_18 IS 'Tinh trang rang vinh vien so 18 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_17 IS 'Tinh trang rang vinh vien so 17 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_16 IS 'Tinh trang rang vinh vien so 16 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_15 IS 'Tinh trang rang vinh vien so 15 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_14 IS 'Tinh trang rang vinh vien so 14 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_13 IS 'Tinh trang rang vinh vien so 13 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_12 IS 'Tinh trang rang vinh vien so 12 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_11 IS 'Tinh trang rang vinh vien so 11 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_21 IS 'Tinh trang rang vinh vien so 21 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_22 IS 'Tinh trang rang vinh vien so 22 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_23 IS 'Tinh trang rang vinh vien so 23 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_24 IS 'Tinh trang rang vinh vien so 24 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_25 IS 'Tinh trang rang vinh vien so 25 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_26 IS 'Tinh trang rang vinh vien so 26 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_27 IS 'Tinh trang rang vinh vien so 27 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_28 IS 'Tinh trang rang vinh vien so 28 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_48 IS 'Tinh trang rang vinh vien so 48 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_47 IS 'Tinh trang rang vinh vien so 47 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_46 IS 'Tinh trang rang vinh vien so 46 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_45 IS 'Tinh trang rang vinh vien so 45 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_44 IS 'Tinh trang rang vinh vien so 44 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_43 IS 'Tinh trang rang vinh vien so 43 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_42 IS 'Tinh trang rang vinh vien so 42 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_41 IS 'Tinh trang rang vinh vien so 41 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_31 IS 'Tinh trang rang vinh vien so 31 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_32 IS 'Tinh trang rang vinh vien so 32 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_33 IS 'Tinh trang rang vinh vien so 33 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_34 IS 'Tinh trang rang vinh vien so 34 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_35 IS 'Tinh trang rang vinh vien so 35 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_36 IS 'Tinh trang rang vinh vien so 36 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_37 IS 'Tinh trang rang vinh vien so 37 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_38 IS 'Tinh trang rang vinh vien so 38 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_55 IS 'Tinh trang rang sua so 55 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_54 IS 'Tinh trang rang sua so 54 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_53 IS 'Tinh trang rang sua so 53 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_52 IS 'Tinh trang rang sua so 52 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_51 IS 'Tinh trang rang sua so 51 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_61 IS 'Tinh trang rang sua so 61 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_62 IS 'Tinh trang rang sua so 62 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_63 IS 'Tinh trang rang sua so 63 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_64 IS 'Tinh trang rang sua so 64 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_65 IS 'Tinh trang rang sua so 65 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_85 IS 'Tinh trang rang sua so 85 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_84 IS 'Tinh trang rang sua so 84 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_83 IS 'Tinh trang rang sua so 83 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_82 IS 'Tinh trang rang sua so 82 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_81 IS 'Tinh trang rang sua so 81 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_71 IS 'Tinh trang rang sua so 71 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_72 IS 'Tinh trang rang sua so 72 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_73 IS 'Tinh trang rang sua so 73 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_74 IS 'Tinh trang rang sua so 74 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TOOTH_75 IS 'Tinh trang rang sua so 75 - ma trong danh muc NenTangKSK_TinhTrangRang cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TEST_DATE IS 'Ngay xet nghiem, dang yyyyMMddHHmmss';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TEST_UNIT_NAME IS 'Don vi xet nghiem';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.TEST_RESULT IS 'Ket qua xet nghiem';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.IMAGING_RESULT IS 'Ket qua chan doan hinh anh';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SYT_SUGGEST_ID IS 'De nghi - ma trong danh muc KetLuan_DeNghi cua cong';
COMMENT ON COLUMN HIS_KSK_SYT_HCM_M2.SUGGEST_OTHER IS 'De nghi khac, ghi ro';
