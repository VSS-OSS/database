-- ============================================================
-- Bảng con: HIS_ECDS_MALARIA_MEDICINE (thuốc sốt rét)
-- ============================================================
CREATE TABLE HIS_ECDS_MALARIA_MEDICINE (
    ID                        NUMBER(19)    NOT NULL,
    CREATE_TIME               NUMBER(14),
    MODIFY_TIME               NUMBER(14),
    CREATOR                   VARCHAR2(50),
    MODIFIER                  VARCHAR2(50),
    APP_CREATOR               VARCHAR2(50),
    APP_MODIFIER              VARCHAR2(50),
    IS_ACTIVE                 NUMBER(1)     DEFAULT 1,
    IS_DELETE                 NUMBER(1)     DEFAULT 0,
    GROUP_CODE                VARCHAR2(50),
    ECDS_DISEASE_CASE_ID      NUMBER(19)    NOT NULL,
    MEDICINE_CODE             VARCHAR2(50),
    MEDICINE_NAME             VARCHAR2(500),
    QUANTITY                  NUMBER(12,2),
    UNIT_CODE                 VARCHAR2(50),
    DAY_COUNT                 NUMBER,
    NOTE                      VARCHAR2(500),
    CONSTRAINT PK_HIS_ECDS_MALARIA_MED PRIMARY KEY (ID),
    CONSTRAINT FK_ECDS_MALARIA_MED_CASE FOREIGN KEY (ECDS_DISEASE_CASE_ID)
        REFERENCES HIS_ECDS_DISEASE_CASE (ID)
);

CREATE SEQUENCE SEQ_HIS_ECDS_MALARIA_MED START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE INDEX IDX_ECDS_MALARIA_MED_CASE ON HIS_ECDS_MALARIA_MEDICINE (ECDS_DISEASE_CASE_ID);


COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.ECDS_DISEASE_CASE_ID IS 'Khóa ngoại ca bệnh (HIS_ECDS_DISEASE_CASE.ID)';
COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.MEDICINE_CODE        IS 'Mã thuốc sốt rét (danh mục thuoc-sot-ret ECDS)';
COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.MEDICINE_NAME        IS 'Tên thuốc (snapshot hiển thị)';
COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.QUANTITY             IS 'Số lượng/liều dùng';
COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.UNIT_CODE            IS 'Đơn vị tính (danh mục don-vi-tinh)';
COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.DAY_COUNT            IS 'Số ngày dùng';
COMMENT ON COLUMN HIS_ECDS_MALARIA_MEDICINE.NOTE                 IS 'Ghi chú';
