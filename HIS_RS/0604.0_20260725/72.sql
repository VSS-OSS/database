CREATE OR REPLACE PACKAGE HIS_RS.PKG_KSK_CODE AS

  -- Cap SO THU TU KSK ke tiep (7 chu so) cho 1 loai, theo nam.
  --  P_CODE     : (OUT) tra ra, vi du '0000001'
  --  P_KSK_TYPE : OVER_EIGHTEEN | UNDER_EIGHTEEN | UNDER_SIX | OTHER
  --  P_TIME     : thoi diem (so Inventec yyyymmddhh24miss hoac yyyymmdd) de lay NAM.
  --               NULL -> lay nam he thong (SYSDATE).
  PROCEDURE PRO_GET(P_CODE     OUT VARCHAR2,
                    P_KSK_TYPE IN  VARCHAR2,
                    P_TIME     IN  NUMBER);

END PKG_KSK_CODE;
/
