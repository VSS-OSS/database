-- Viec 61363: BVNTP - So phieu bang ke chay tu 1 theo ngay, in tren bang ke tong hop 697 (Mps000512)
-- Backend : MOS (cap so khi luu chi dinh dich vu, ke don ngoai tru; API api/HisTreatment/IssueExamOrder)
-- Frontend: HIS.Desktop.Plugins.Library.PrintBordereau (khoa in SOPHIEUMAU38 tren Mps000512)
-- Cau hinh MOS.HIS_TREATMENT.IS_ISSUE_EXAM_ORDER = 1: ap dung. Khac 1: khong ap dung (mac dinh tat).

-- (1) HAI COT MOI TREN HIS_TREATMENT

DECLARE
  V_EXISTS NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_EXISTS
    FROM USER_TAB_COLUMNS
   WHERE TABLE_NAME = 'HIS_TREATMENT' AND COLUMN_NAME = 'SOPHIEUMAU38';
  IF V_EXISTS = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_TREATMENT ADD (SOPHIEUMAU38 NUMBER(19))';
  END IF;

  SELECT COUNT(*) INTO V_EXISTS
    FROM USER_TAB_COLUMNS
   WHERE TABLE_NAME = 'HIS_TREATMENT' AND COLUMN_NAME = 'SOPHIEUMAU38_LOAI';
  IF V_EXISTS = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_TREATMENT ADD (SOPHIEUMAU38_LOAI NUMBER(19))';
  END IF;
END;
/

COMMENT ON COLUMN HIS_TREATMENT.SOPHIEUMAU38 IS 'So phieu bang ke cua ho so: chay tu 1 theo ngay, moi dien dieu tri mot day. Cap tu dong boi PKG_TREATMENT_EXAM_ORDER.PRO_ISSUE khi MOS.HIS_TREATMENT.IS_ISSUE_EXAM_ORDER = 1'
/
COMMENT ON COLUMN HIS_TREATMENT.SOPHIEUMAU38_LOAI IS 'Dien dieu tri (HIS_TREATMENT_TYPE.ID) ma SOPHIEUMAU38 thuoc ve. Ho so doi dien thi duoc cap so moi trong day cua dien moi'
/

-- (2) GOI CAP SO
--     Bo dem o HIS_ORDINAL: TYPE = 30, BASE = 'SP38_' || dien || '_' || yyyymmdd.
--     Dien Kham: chi BHYT, tinh theo ngay vao vien (IN_DATE).
--     Dien khac: moi doi tuong, tinh theo ngay vao dieu tri (CLINICAL_IN_TIME).
--     P_ONLY_BHYT = 1 (goi khi luu chi dinh, ke don): chi cap neu ho so la BHYT.
--     P_ONLY_BHYT = 0 (goi khi in bang ke): cap cho moi ho so thuoc dien duoc cap.

CREATE OR REPLACE PACKAGE PKG_TREATMENT_EXAM_ORDER AS
  PROCEDURE PRO_ISSUE(P_TREATMENT_ID         IN  NUMBER,
                      P_BHYT_PATIENT_TYPE_ID IN  NUMBER,
                      P_ONLY_BHYT            IN  NUMBER,
                      P_NUM_ORDER            OUT NUMBER);
END PKG_TREATMENT_EXAM_ORDER;
/

CREATE OR REPLACE PACKAGE BODY PKG_TREATMENT_EXAM_ORDER AS
  PROCEDURE PRO_ISSUE(P_TREATMENT_ID         IN  NUMBER,
                      P_BHYT_PATIENT_TYPE_ID IN  NUMBER,
                      P_ONLY_BHYT            IN  NUMBER,
                      P_NUM_ORDER            OUT NUMBER) AS
    V_TYPE      CONSTANT NUMBER := 30;  -- HIS_ORDINAL: SO PHIEU BANG KE THEO NGAY
    V_TYPE_KHAM CONSTANT NUMBER := 1;   -- HIS_TREATMENT_TYPE.ID cua dien Kham
    V_ORDER     HIS_TREATMENT.SOPHIEUMAU38%TYPE;
    V_LOAI      HIS_TREATMENT.SOPHIEUMAU38_LOAI%TYPE;
    V_IN_DATE   HIS_TREATMENT.IN_DATE%TYPE;
    V_IN_TIME   HIS_TREATMENT.IN_TIME%TYPE;
    V_CLI_TIME  HIS_TREATMENT.CLINICAL_IN_TIME%TYPE;
    V_TREA_TYPE HIS_TREATMENT.TDL_TREATMENT_TYPE_ID%TYPE;
    V_PATY      HIS_TREATMENT.TDL_PATIENT_TYPE_ID%TYPE;
    V_IS_BHYT   BOOLEAN;
    V_DAY       VARCHAR2(8);
    V_BASE      HIS_ORDINAL.BASE%TYPE;
    V_COUNT     HIS_ORDINAL.COUNT%TYPE;
    V_ERRM      VARCHAR2(4000);
  BEGIN
    P_NUM_ORDER := NULL;
    IF P_TREATMENT_ID IS NULL OR P_BHYT_PATIENT_TYPE_ID IS NULL THEN
      RETURN;
    END IF;

    -- Khoa dong ho so de hai noi cung cap so cho mot ho so phai cho nhau
    SELECT SOPHIEUMAU38, SOPHIEUMAU38_LOAI, IN_DATE, IN_TIME, CLINICAL_IN_TIME,
           TDL_TREATMENT_TYPE_ID, TDL_PATIENT_TYPE_ID
      INTO V_ORDER, V_LOAI, V_IN_DATE, V_IN_TIME, V_CLI_TIME, V_TREA_TYPE, V_PATY
      FROM HIS_TREATMENT
     WHERE ID = P_TREATMENT_ID
       FOR UPDATE;

    IF V_TREA_TYPE IS NULL THEN
      ROLLBACK;
      RETURN;
    END IF;

    V_IS_BHYT := (NVL(V_PATY, -1) = P_BHYT_PATIENT_TYPE_ID);

    -- Dien Kham khong phai BHYT: khong co so (ke ca khi truoc do tung duoc cap)
    IF V_TREA_TYPE = V_TYPE_KHAM AND NOT V_IS_BHYT THEN
      ROLLBACK;
      RETURN;
    END IF;

    -- Da co so cua dung dien hien tai thi tra so cu
    IF V_ORDER IS NOT NULL AND V_LOAI = V_TREA_TYPE THEN
      ROLLBACK;
      P_NUM_ORDER := V_ORDER;
      RETURN;
    END IF;

    -- Goi tu luu chi dinh, ke don: chi cap cho ho so BHYT
    IF NVL(P_ONLY_BHYT, 0) = 1 AND NOT V_IS_BHYT THEN
      ROLLBACK;
      RETURN;
    END IF;

    -- Ngay tinh so
    IF V_TREA_TYPE = V_TYPE_KHAM THEN
      V_DAY := SUBSTR(TO_CHAR(V_IN_DATE, 'FM99999999999999'), 1, 8);
    ELSE
      V_DAY := SUBSTR(TO_CHAR(NVL(V_CLI_TIME, V_IN_TIME), 'FM99999999999999'), 1, 8);
    END IF;
    IF V_DAY IS NULL OR LENGTH(V_DAY) <> 8 THEN
      ROLLBACK;
      RETURN;
    END IF;

    V_BASE := 'SP38_' || TO_CHAR(V_TREA_TYPE) || '_' || V_DAY;

    UPDATE HIS_ORDINAL SET COUNT = COUNT + 1
     WHERE TYPE = V_TYPE AND BASE = V_BASE
    RETURNING COUNT INTO V_COUNT;
    IF SQL%ROWCOUNT = 0 THEN
      BEGIN
        INSERT INTO HIS_ORDINAL("TYPE", "BASE", "COUNT", "DESCRIPTION")
        VALUES (V_TYPE, V_BASE, 1, 'SO PHIEU BANG KE THEO NGAY');
        V_COUNT := 1;
      EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
          -- Noi khac vua tao dong dem cua ngay nay: tang tiep tren dong do
          UPDATE HIS_ORDINAL SET COUNT = COUNT + 1
           WHERE TYPE = V_TYPE AND BASE = V_BASE
          RETURNING COUNT INTO V_COUNT;
          IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Khong tang duoc HIS_ORDINAL TYPE = 30, BASE = ' || V_BASE);
          END IF;
      END;
    END IF;

    UPDATE HIS_TREATMENT
       SET SOPHIEUMAU38 = V_COUNT,
           SOPHIEUMAU38_LOAI = V_TREA_TYPE
     WHERE ID = P_TREATMENT_ID;
    COMMIT;
    P_NUM_ORDER := V_COUNT;
  EXCEPTION
    WHEN OTHERS THEN
      V_ERRM := SQLCODE || '.' || SQLERRM;
      ROLLBACK;
      P_NUM_ORDER := NULL;
      BEGIN
        PRO_INSERT_DB_LOG('PKG_TREATMENT_EXAM_ORDER', V_ERRM || '.P_TREATMENT_ID=' || P_TREATMENT_ID, 'PRO_ISSUE');
      EXCEPTION
        WHEN OTHERS THEN NULL;
      END;
  END PRO_ISSUE;
END PKG_TREATMENT_EXAM_ORDER;
/

-- (3) CHU THICH COT HIS_ORDINAL.TYPE: giu nguyen phan cu, them 29 va 30

COMMENT ON COLUMN HIS_ORDINAL."TYPE" IS 'TYPE=1-SO RA VIEN;2-SO YEU CAU DICH VU;3-SO CHUNG TU GIAO DICH;4-SO HOA DON;5-CHUONG TRINH Y TE;6-SO DANG KY TIEP DON;7-SO NHAP VIEN;8-SO CHUYEN VIEN;9-SO UONG VITAMIN A;10-SO KHAM SANG LOC TIEM CHUNG;11-SO TIEM CHUNG;12-SO TT GOI VAO PHONG LAY MAU;13-MA THU CAP CUA PHIEU XUAT;14-SO CHUNG SINH;15-SO LUU TRU TRONG MEDI_RECORD;16-MA THU CAP PHIEU NHAP;17-STT CHO KET LUAT PHONG KHAM;18-SO CHUONG THUONG - GIAY CHUNG NHAN TAI NAN THUONG TICH;19-SO BANG KE;20-SO KSK LAI XE;21-SO GKSK;22-SO GIAI PHAU BENH;23-;24-SO THU TU TU VAN KHAM TU XA;25-SO STT PHAT THUOC;26-MA TRA CUU HOA DON;27- SO KSK NGHE NGHIEP;28-SO KSK LAI XE V2;29-SO THU TU TIEP DON;30-SO PHIEU BANG KE THEO NGAY'
/

-- (4) BIEN DICH LAI CAC DOI TUONG BI MAT HIEU LUC DO THEM COT VAO HIS_TREATMENT
--     Them cot lam Oracle danh dau INVALID moi doi tuong phu thuoc (PKG_START_SERVICE_REQ,
--     cac view va trigger doc HIS_TREATMENT...). Oracle tu bien dich lai o lan goi ke tiep,
--     nhung bien dich ngay tai day de khong de lai doi tuong INVALID tren he thong.
--     Doi tuong hong san tu truoc thi bo qua, khong lam dung script.

BEGIN
  FOR R IN (SELECT OBJECT_NAME, OBJECT_TYPE
              FROM USER_OBJECTS
             WHERE STATUS = 'INVALID'
               AND OBJECT_TYPE IN ('PACKAGE BODY', 'PACKAGE', 'VIEW', 'TRIGGER', 'PROCEDURE', 'FUNCTION')) LOOP
    BEGIN
      IF R.OBJECT_TYPE = 'PACKAGE BODY' THEN
        EXECUTE IMMEDIATE 'ALTER PACKAGE "' || R.OBJECT_NAME || '" COMPILE BODY';
      ELSE
        EXECUTE IMMEDIATE 'ALTER ' || R.OBJECT_TYPE || ' "' || R.OBJECT_NAME || '" COMPILE';
      END IF;
    EXCEPTION
      WHEN OTHERS THEN NULL;
    END;
  END LOOP;
END;
/

-- (5) KHOA CAU HINH

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_TREATMENT.IS_ISSUE_EXAM_ORDER',
       '0',
       '0',
       'Tự cấp số phiếu bảng kê (HIS_TREATMENT.SOPHIEUMAU38) chạy từ 1 theo ngày, mỗi diện điều trị một dãy. Diện Khám chỉ cấp cho hồ sơ BHYT, các diện khác cấp cho mọi đối tượng' || CHR(13) || CHR(10) ||
       '- 1: Cấp khi bác sĩ lưu chỉ định dịch vụ hoặc kê đơn ngoại trú lần đầu cho hồ sơ BHYT; hồ sơ chưa có số mà in bảng kê tổng hợp 697 (Mps000512) thì cấp lúc in' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Không cấp số, ô "Số phiếu" trên bảng kê để trống',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.Bordereau',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.IS_ISSUE_EXAM_ORDER')
/
COMMIT
/
