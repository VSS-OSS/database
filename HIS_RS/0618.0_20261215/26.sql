-- Them loai PRO_DRIVER: so giay KSK dinh ky nguoi hanh nghe lai xe o to (Mau 06 TT 25/2026).
-- Ban goc: HIS_RS 0613.0_20261003/9.sql (chi doi danh sach loai hop le).
CREATE OR REPLACE PACKAGE BODY PKG_KSK_CODE AS

  PROCEDURE PRO_GET(P_CODE     OUT VARCHAR2,
                    P_KSK_TYPE IN  VARCHAR2,
                    P_TIME     IN  NUMBER) IS
    v_year NUMBER(4);
    v_no   NUMBER(10);
  BEGIN
    IF P_KSK_TYPE IS NULL THEN
      RAISE_APPLICATION_ERROR(-20001, 'PKG_KSK_CODE.PRO_GET: thieu P_KSK_TYPE');
    END IF;
    IF P_KSK_TYPE NOT IN ('OVER_EIGHTEEN','UNDER_EIGHTEEN','UNDER_SIX','OTHER','MENTAL','PRO_DRIVER') THEN
      RAISE_APPLICATION_ERROR(-20002, 'PKG_KSK_CODE.PRO_GET: P_KSK_TYPE khong hop le = ' || P_KSK_TYPE);
    END IF;

    -- NAM: 4 chu so dau cua P_TIME (dung duoc cho ca 8 & 14 so); NULL -> nam he thong.
    IF P_TIME IS NOT NULL AND LENGTH(TO_CHAR(P_TIME)) >= 8 THEN
      v_year := TO_NUMBER(SUBSTR(TO_CHAR(P_TIME), 1, 4));
    ELSE
      v_year := EXTRACT(YEAR FROM SYSDATE);
    END IF;

    -- Tang dem theo (loai, nam). UPDATE...RETURNING khoa dong dem toi khi COMMIT ->
    -- phien khac goi cung luc se cho roi lay so ke tiep -> KHONG cap trung.
    UPDATE HIS_RS.HIS_KSK_NUMBER
       SET CURRENT_NO = CURRENT_NO + 1,
           MODIFY_TIME = TO_NUMBER(TO_CHAR(SYSDATE, 'yyyymmddhh24miss'))
     WHERE KSK_TYPE = P_KSK_TYPE
       AND SEQ_YEAR = v_year
    RETURNING CURRENT_NO INTO v_no;

    -- Chua co dong cho nam nay (so dau tien trong nam) -> tao moi = 1.
    IF SQL%ROWCOUNT = 0 THEN
      BEGIN
        INSERT INTO HIS_RS.HIS_KSK_NUMBER (ID, CREATE_TIME, IS_ACTIVE, IS_DELETE, KSK_TYPE, SEQ_YEAR, CURRENT_NO)
        VALUES (HIS_RS.HIS_KSK_NUMBER_SEQ.NEXTVAL,
                TO_NUMBER(TO_CHAR(SYSDATE, 'yyyymmddhh24miss')),
                1, 0, P_KSK_TYPE, v_year, 1);
        v_no := 1;
      EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
          -- Phien khac vua chen dong nam -> tang tiep tren dong do.
          UPDATE HIS_RS.HIS_KSK_NUMBER
             SET CURRENT_NO = CURRENT_NO + 1,
                 MODIFY_TIME = TO_NUMBER(TO_CHAR(SYSDATE, 'yyyymmddhh24miss'))
           WHERE KSK_TYPE = P_KSK_TYPE
             AND SEQ_YEAR = v_year
          RETURNING CURRENT_NO INTO v_no;
      END;
    END IF;

    -- KHONG COMMIT o day: di theo transaction cua API ket luan.
    P_CODE := LPAD(TO_CHAR(v_no), 7, '0');   -- 0000001, 0000002, ...

  END PRO_GET;

END PKG_KSK_CODE;