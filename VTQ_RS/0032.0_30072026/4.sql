-- ============================================================================
-- [CHẠY TRÊN PROD] - schema VTQ_RS
-- Bảng ĐƠN VỊ PHÁT HÀNH HÓA ĐƠN cho VÉ DỊCH VỤ (VTQ_SERVICE_EINV_UNIT).
-- Đây là bảng CẤU HÌNH BÊN BÁN (provider CID + tài khoản + loại HĐ + mẫu số/ký hiệu),
-- KHÁC với VTQ_INVOICE_ISSUING_UNIT (danh mục người MUA).
-- VTQ_SERVICE.INVOICE_ISSUING_UNIT_ID trỏ tới VTQ_SERVICE_EINV_UNIT.ID.
-- An toàn chạy lại (bỏ qua nếu đã tồn tại). Chạy SAU 01/02.
-- ============================================================================

SET SERVEROUTPUT ON

-- ---------- Tạo bảng (bỏ qua nếu đã có) ----------
BEGIN EXECUTE IMMEDIATE q'{
CREATE TABLE VTQ_RS.VTQ_SERVICE_EINV_UNIT (
    ID                     NUMBER(19)   NOT NULL,
    CREATE_TIME            NUMBER(14),
    MODIFY_TIME            NUMBER(14),
    CREATOR                VARCHAR2(50 CHAR),
    MODIFIER               VARCHAR2(50 CHAR),
    APP_CREATOR            VARCHAR2(50 CHAR),
    APP_MODIFIER           VARCHAR2(50 CHAR),
    IS_ACTIVE              NUMBER(2),
    IS_DELETE              NUMBER(2),
    GROUP_CODE             VARCHAR2(50 CHAR),
    NAME                   VARCHAR2(500 CHAR),
    TAX_CODE               VARCHAR2(20 CHAR),
    ADDRESS                VARCHAR2(2000 CHAR),
    EINV_PARTNER_ID        NUMBER(19),
    EINVOICE_OPTION        NUMBER(4),
    EINVOICE_USER          VARCHAR2(200 CHAR),
    EINVOICE_PASS_ENCRYPT  VARCHAR2(500 CHAR),
    SECURE_KEY_ENCRYPT     VARCHAR2(500 CHAR),
    E_PATTERN              VARCHAR2(50 CHAR),
    E_SERIAL               VARCHAR2(50 CHAR),
    VISIT_PLACE_ID         NUMBER(19),
    CONSTRAINT PK_VTQ_SERVICE_EINV_UNIT PRIMARY KEY (ID)) }';
EXCEPTION WHEN OTHERS THEN IF SQLCODE=-955 THEN NULL; ELSE RAISE; END IF; END;
/

-- ---------- SEQUENCE + TRIGGER sinh ID: CHỈ tạo khi bảng CHƯA có trigger INSERT ----------
DECLARE n_trg NUMBER;
BEGIN
  SELECT COUNT(*) INTO n_trg FROM all_triggers
   WHERE owner='VTQ_RS' AND table_name='VTQ_SERVICE_EINV_UNIT'
     AND UPPER(triggering_event) LIKE '%INSERT%';
  IF n_trg = 0 THEN
    BEGIN EXECUTE IMMEDIATE 'CREATE SEQUENCE VTQ_RS.SEQ_VTQ_SERVICE_EINV_UNIT START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE';
    EXCEPTION WHEN OTHERS THEN IF SQLCODE=-955 THEN NULL; ELSE RAISE; END IF; END;
    EXECUTE IMMEDIATE 'CREATE OR REPLACE TRIGGER VTQ_RS.TRG_VTQ_SERVICE_EINV_UNIT '||
      'BEFORE INSERT ON VTQ_RS.VTQ_SERVICE_EINV_UNIT FOR EACH ROW WHEN (NEW.ID IS NULL) '||
      'BEGIN :NEW.ID := VTQ_RS.SEQ_VTQ_SERVICE_EINV_UNIT.NEXTVAL; END;';
    DBMS_OUTPUT.PUT_LINE('Created SEQ+TRG cho VTQ_SERVICE_EINV_UNIT');
  ELSE
    DBMS_OUTPUT.PUT_LINE('VTQ_SERVICE_EINV_UNIT: da co trigger INSERT -> BO QUA');
  END IF;
END;
/

-- ---------- Index truy vấn theo điểm ----------
BEGIN EXECUTE IMMEDIATE 'CREATE INDEX VTQ_RS.IDX_VSEU_VISIT_PLACE ON VTQ_RS.VTQ_SERVICE_EINV_UNIT (VISIT_PLACE_ID)';
EXCEPTION WHEN OTHERS THEN IF SQLCODE IN (-955,-1408) THEN NULL; ELSE RAISE; END IF; END;
/

COMMIT;

-- GHI CHÚ:
-- - EINVOICE_PASS_ENCRYPT / SECURE_KEY_ENCRYPT lưu MẬT KHẨU đã MÃ HÓA (TripleDES,
--   key = AppSettings 'VTQ.MANAGER.KeyDecrypt'). KHÔNG nhập plaintext trực tiếp vào DB;
--   nhập qua màn web "Đơn vị phát hành hóa đơn" để hệ thống tự mã hóa.
-- - EINV_PARTNER_ID: 1=CID, 2=Viettel, 3=SoftDreams, 4=MInvoice, 5=Nacencomm (vé DV hiện hỗ trợ CID).
-- - EINVOICE_OPTION vé DV: 1=NORMAL (api/tt78/hoadon/xuathoadon), 2=GDT (api/tt78/hoadonmtt/xuathoadon).
-- - E_PATTERN = mẫu số, E_SERIAL = ký hiệu (đúng theo nhà cung cấp cấp).
