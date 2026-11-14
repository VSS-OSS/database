-- ============================================================
-- Bảng con: HIS_ECDS_TRAVEL_HISTORY (lịch sử di chuyển dịch tễ)
-- ============================================================
CREATE TABLE HIS_ECDS_TRAVEL_HISTORY (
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
    ECDS_DISEASE_CASE_ID      NUMBER(18)    NOT NULL,
    FROM_DATE                 NUMBER(14),
    TO_DATE                   NUMBER(14),
    LOCATION_COMMUNE_CODE     VARCHAR2(20),
    LOCATION_NAME             VARCHAR2(500),
    NOTE                      VARCHAR2(500),
    CONSTRAINT PK_HIS_ECDS_TRAVEL_HIS PRIMARY KEY (ID),
    CONSTRAINT FK_ECDS_TRAVEL_HIS_CASE FOREIGN KEY (ECDS_DISEASE_CASE_ID)
        REFERENCES HIS_ECDS_DISEASE_CASE (ID)
);

CREATE SEQUENCE SEQ_HIS_ECDS_TRAVEL_HIS START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE INDEX IDX_ECDS_TRAVEL_HIS_CASE ON HIS_ECDS_TRAVEL_HISTORY (ECDS_DISEASE_CASE_ID);

COMMENT ON COLUMN HIS_ECDS_TRAVEL_HISTORY.ECDS_DISEASE_CASE_ID  IS 'Khóa ngoại ca bệnh (HIS_ECDS_DISEASE_CASE.ID)';
COMMENT ON COLUMN HIS_ECDS_TRAVEL_HISTORY.FROM_DATE             IS 'Từ ngày (yyyyMMddHHmmss)';
COMMENT ON COLUMN HIS_ECDS_TRAVEL_HISTORY.TO_DATE               IS 'Đến ngày (yyyyMMddHHmmss)';
COMMENT ON COLUMN HIS_ECDS_TRAVEL_HISTORY.LOCATION_COMMUNE_CODE IS 'Mã xã nơi đến (GSO)';
COMMENT ON COLUMN HIS_ECDS_TRAVEL_HISTORY.LOCATION_NAME         IS 'Địa danh (snapshot hiển thị)';
COMMENT ON COLUMN HIS_ECDS_TRAVEL_HISTORY.NOTE                  IS 'Ghi chú';
