CREATE TABLE VNT_QR_LOGIN_SESSION (
    ID VARCHAR2(36 BYTE) NOT NULL, -- Khóa chính, định danh duy nhất bản ghi

    -- Audit fields chuẩn hệ thống
    CREATE_TIME NUMBER(14),        -- Thời gian tạo bản ghi (yyyyMMddHHmmss)
    CREATOR VARCHAR2(50),          -- Người tạo
    MODIFY_TIME NUMBER(14),        -- Thời gian cập nhật cuối
    MODIFIER VARCHAR2(50),         -- Người cập nhật cuối
    IS_ACTIVE NUMBER(1, 0) DEFAULT 1, -- Trạng thái hoạt động (1: active, 0: inactive)
    IS_DELETE NUMBER(1, 0) DEFAULT 0, -- Đánh dấu xóa mềm (1: đã xóa, 0: chưa xóa)
    APP_CREATOR VARCHAR2(50),      -- Ứng dụng tạo
    APP_MODIFIER VARCHAR2(50),     -- Ứng dụng cập nhật cuối
    GROUP_CODE VARCHAR2(100),      -- Mã nhóm dữ liệu

    SESSION_ID   VARCHAR2(36),     -- Mã phiên QR (UUID), unique
    USER_ID      VARCHAR2(64),     -- Mã người dùng xác thực
    STATUS       NUMBER(1),        -- Trạng thái phiên (Pending, Confirmed, ...)
    CREATED_AT   NUMBER(14),        -- Thời điểm tạo phiên QR
    EXPIRES_AT   NUMBER(14),        -- Thời điểm hết hạn phiên QR
    DEVICE_INFO  VARCHAR2(256),    -- Thông tin thiết bị xác thực

    CONSTRAINT PK_QR_LOGIN_SESSION PRIMARY KEY (ID),
    CONSTRAINT UQ_QR_LOGIN_SESSION_SESSIONID UNIQUE (SESSION_ID)
);
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.ID IS 'ID bản ghi (GUID), khóa chính';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.CREATE_TIME IS 'Thời gian tạo bản ghi (yyyyMMddHHmmss)';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.CREATOR IS 'Người tạo bản ghi';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.MODIFY_TIME IS 'Thời gian cập nhật cuối';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.MODIFIER IS 'Người cập nhật cuối';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.IS_ACTIVE IS 'Trạng thái hoạt động (1: active, 0: inactive)';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.IS_DELETE IS 'Đánh dấu xóa mềm (1: đã xóa, 0: chưa xóa)';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.APP_CREATOR IS 'Ứng dụng tạo bản ghi';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.APP_MODIFIER IS 'Ứng dụng cập nhật cuối';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.GROUP_CODE IS 'Mã nhóm dữ liệu';

COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.SESSION_ID IS 'Mã phiên QR (UUID), duy nhất';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.USER_ID IS 'Mã người dùng xác thực';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.STATUS IS 'Trạng thái phiên QR (0:Pending,1:Scanned,2:Confirmed,3:Expired,4:Rejected)';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.CREATED_AT IS 'Thời điểm tạo phiên QR';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.EXPIRES_AT IS 'Thời điểm hết hạn phiên QR';
COMMENT ON COLUMN VNT_QR_LOGIN_SESSION.DEVICE_INFO IS 'Thông tin thiết bị xác thực';
COMMIT;