-- Viec TN-439 (BV Nguyen Tri Phuong): Rang buoc chi 1 giay hen trong 1 dot kham, so giay hen rieng.
-- Backend : MOS (cap so khi luu xu ly kham co ngay hen, khi ket thuc dieu tri co luu ngay hen)
-- Frontend: His.Bhyt.ExportXml.XML130.XML14 (SO_GIAYHEN_KL lay so giay hen)
-- Cau hinh MOS.HIS_TREATMENT.APPOINTMENT.ONLY_ONE_PER_TREATMENT = 1: ap dung. Khac 1: khong ap dung (mac dinh tat).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

-- (1) COT MOI TREN HIS_TREATMENT

DECLARE
  V_EXISTS NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_EXISTS
    FROM USER_TAB_COLUMNS
   WHERE TABLE_NAME = 'HIS_TREATMENT' AND COLUMN_NAME = 'APPOINTMENT_PAPER_CODE';
  IF V_EXISTS = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_TREATMENT ADD (APPOINTMENT_PAPER_CODE VARCHAR2(20))';
  END IF;
END;
/

COMMENT ON COLUMN HIS_TREATMENT.APPOINTMENT_PAPER_CODE IS 'So giay hen kham cua ho so, dang 00000123/2026, danh lai tu 1 moi nam. Moi ho so toi da mot so. Cap boi MOS (PKG_TREATMENT_APPT_PAPER_CODE.PRO_GET) khi MOS.HIS_TREATMENT.APPOINTMENT.ONLY_ONE_PER_TREATMENT = 1'
/

-- (2) GOI CAP SO
--     Bo dem o HIS_ORDINAL: TYPE = 31, BASE = nam 4 chu so (yyyy) lay tu P_TIME.
--     Chi tang bo dem va tra so; MOS tu ghi so vao HIS_TREATMENT trong giao dich luu cua minh
--     (giong so ra vien END_CODE). Bo dem chay trong giao dich rieng (AUTONOMOUS_TRANSACTION)
--     nen khong cho khoa dong ho so ma MOS dang sua.

CREATE OR REPLACE PACKAGE PKG_TREATMENT_APPT_PAPER_CODE AS
  PROCEDURE PRO_GET(P_TIME                   IN  NUMBER,
                    P_APPOINTMENT_PAPER_CODE OUT VARCHAR2);
END PKG_TREATMENT_APPT_PAPER_CODE;
/

CREATE OR REPLACE PACKAGE BODY PKG_TREATMENT_APPT_PAPER_CODE AS
  PROCEDURE PRO_GET(P_TIME                   IN  NUMBER,
                    P_APPOINTMENT_PAPER_CODE OUT VARCHAR2) AS
    PRAGMA AUTONOMOUS_TRANSACTION;
    V_TYPE  CONSTANT NUMBER := 31;  -- HIS_ORDINAL: SO GIAY HEN KHAM
    V_YEAR  VARCHAR2(4);
    V_COUNT HIS_ORDINAL.COUNT%TYPE;
    V_ERRM  VARCHAR2(4000);
  BEGIN
    P_APPOINTMENT_PAPER_CODE := NULL;
    V_YEAR := SUBSTR(TO_CHAR(P_TIME, 'FM99999999999999'), 1, 4);
    IF V_YEAR IS NULL OR LENGTH(V_YEAR) <> 4 THEN
      RETURN;
    END IF;

    UPDATE HIS_ORDINAL SET COUNT = COUNT + 1
     WHERE TYPE = V_TYPE AND BASE = V_YEAR
    RETURNING COUNT INTO V_COUNT;
    IF SQL%ROWCOUNT = 0 THEN
      BEGIN
        INSERT INTO HIS_ORDINAL("TYPE", "BASE", "COUNT", "DESCRIPTION")
        VALUES (V_TYPE, V_YEAR, 1, 'SO GIAY HEN KHAM');
        V_COUNT := 1;
      EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
          -- Noi khac vua tao dong dem cua nam nay: tang tiep tren dong do
          UPDATE HIS_ORDINAL SET COUNT = COUNT + 1
           WHERE TYPE = V_TYPE AND BASE = V_YEAR
          RETURNING COUNT INTO V_COUNT;
          IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Khong tang duoc HIS_ORDINAL TYPE = 31, BASE = ' || V_YEAR);
          END IF;
      END;
    END IF;
    COMMIT;

    IF V_COUNT < 100000000 THEN
      P_APPOINTMENT_PAPER_CODE := LPAD(TO_CHAR(V_COUNT), 8, '0') || '/' || V_YEAR;
    ELSE
      P_APPOINTMENT_PAPER_CODE := TO_CHAR(V_COUNT) || '/' || V_YEAR;
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      V_ERRM := SQLCODE || '.' || SQLERRM;
      ROLLBACK;
      P_APPOINTMENT_PAPER_CODE := NULL;
      BEGIN
        PRO_INSERT_DB_LOG('PKG_TREATMENT_APPT_PAPER_CODE', V_ERRM || '.P_TIME=' || P_TIME, 'PRO_GET');
      EXCEPTION
        WHEN OTHERS THEN NULL;
      END;
  END PRO_GET;
END PKG_TREATMENT_APPT_PAPER_CODE;
/

-- (3) CHU THICH COT HIS_ORDINAL.TYPE: giu nguyen phan cu, them 31

COMMENT ON COLUMN HIS_ORDINAL."TYPE" IS 'TYPE=1-SO RA VIEN;2-SO YEU CAU DICH VU;3-SO CHUNG TU GIAO DICH;4-SO HOA DON;5-CHUONG TRINH Y TE;6-SO DANG KY TIEP DON;7-SO NHAP VIEN;8-SO CHUYEN VIEN;9-SO UONG VITAMIN A;10-SO KHAM SANG LOC TIEM CHUNG;11-SO TIEM CHUNG;12-SO TT GOI VAO PHONG LAY MAU;13-MA THU CAP CUA PHIEU XUAT;14-SO CHUNG SINH;15-SO LUU TRU TRONG MEDI_RECORD;16-MA THU CAP PHIEU NHAP;17-STT CHO KET LUAT PHONG KHAM;18-SO CHUONG THUONG - GIAY CHUNG NHAN TAI NAN THUONG TICH;19-SO BANG KE;20-SO KSK LAI XE;21-SO GKSK;22-SO GIAI PHAU BENH;23-;24-SO THU TU TU VAN KHAM TU XA;25-SO STT PHAT THUOC;26-MA TRA CUU HOA DON;27- SO KSK NGHE NGHIEP;28-SO KSK LAI XE V2;29-SO THU TU TIEP DON;30-SO PHIEU BANG KE THEO NGAY;31-SO GIAY HEN KHAM'
/

-- (4) DUA COT MOI VAO V_HIS_TREATMENT_12
--     Lay dung dinh nghia dang co tren DB (khong chep lai van ban view) de khong ghi de
--     thay doi rieng cua tung moi truong. Hai kieu dinh nghia dang gap:
--     - SELECT TREA.* (HKPRO): Oracle luu danh sach cot co dinh luc tao, chi can tao lai.
--     - Liet ke tung cot (VPN .201): chen TREA.APPOINTMENT_PAPER_CODE truoc FROM HIS_TREATMENT TREA.
--     View da co cot thi bo qua.

DECLARE
  V_TEXT   VARCHAR2(32767);
  V_EXISTS NUMBER;
  V_POS    NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_EXISTS
    FROM USER_TAB_COLUMNS
   WHERE TABLE_NAME = 'V_HIS_TREATMENT_12' AND COLUMN_NAME = 'APPOINTMENT_PAPER_CODE';
  IF V_EXISTS = 0 THEN
    SELECT TEXT INTO V_TEXT FROM USER_VIEWS WHERE VIEW_NAME = 'V_HIS_TREATMENT_12';
    IF INSTR(UPPER(V_TEXT), 'TREA.*') = 0 THEN
      V_POS := REGEXP_INSTR(V_TEXT, '\s+FROM\s+HIS_TREATMENT\s+TREA(\s|$)', 1, 1, 0, 'i');
      IF V_POS = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'V_HIS_TREATMENT_12: khong tim thay FROM HIS_TREATMENT TREA de them cot APPOINTMENT_PAPER_CODE');
      END IF;
      V_TEXT := SUBSTR(V_TEXT, 1, V_POS - 1) || ', TREA.APPOINTMENT_PAPER_CODE' || SUBSTR(V_TEXT, V_POS);
    END IF;
    EXECUTE IMMEDIATE 'CREATE OR REPLACE VIEW V_HIS_TREATMENT_12 AS ' || V_TEXT;
  END IF;
END;
/

-- (5) BIEN DICH LAI CAC DOI TUONG BI MAT HIEU LUC DO THEM COT VAO HIS_TREATMENT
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

-- (6) KHOA CAU HINH

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_TREATMENT.APPOINTMENT.ONLY_ONE_PER_TREATMENT',
       '0',
       '0',
       'Ràng buộc chỉ 1 giấy hẹn trong 1 đợt khám' || CHR(13) || CHR(10) ||
       '- 1: Mỗi hồ sơ chỉ một phòng khám được hẹn. Phòng hẹn đầu tiên được cấp ngay số giấy hẹn (HIS_TREATMENT.APPOINTMENT_PAPER_CODE, dạng 00000123/2026); phòng khám khác không lưu được ngày hẹn. Phòng nào cũng in được Giấy hẹn khám. Phòng nào cũng kết thúc điều trị được, hồ sơ giữ lần hẹn của phòng đã hẹn. XML 130 bảng 14 lấy số giấy hẹn.' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Như hiện tại, không cấp số giấy hẹn',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.TreatmentFinish',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.APPOINTMENT.ONLY_ONE_PER_TREATMENT')
/
-- Da co khoa tu ban truoc (co chan in) thi cap nhat lai mo ta
UPDATE HIS_CONFIG
   SET DESCRIPTION = 'Ràng buộc chỉ 1 giấy hẹn trong 1 đợt khám' || CHR(13) || CHR(10) ||
       '- 1: Mỗi hồ sơ chỉ một phòng khám được hẹn. Phòng hẹn đầu tiên được cấp ngay số giấy hẹn (HIS_TREATMENT.APPOINTMENT_PAPER_CODE, dạng 00000123/2026); phòng khám khác không lưu được ngày hẹn. Phòng nào cũng in được Giấy hẹn khám. Phòng nào cũng kết thúc điều trị được, hồ sơ giữ lần hẹn của phòng đã hẹn. XML 130 bảng 14 lấy số giấy hẹn.' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Như hiện tại, không cấp số giấy hẹn',
       MODULE_LINKS = 'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.TreatmentFinish'
 WHERE KEY = 'MOS.HIS_TREATMENT.APPOINTMENT.ONLY_ONE_PER_TREATMENT'
   AND DESCRIPTION LIKE '%không in được%'
/
COMMIT
/
