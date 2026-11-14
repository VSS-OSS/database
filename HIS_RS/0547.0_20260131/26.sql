CREATE OR REPLACE PACKAGE BODY PKG_INVOICE_LOOKUP_CODE AS

  PROCEDURE PRO_GET(
      P_INVOICE_LOOKUP_CODE OUT VARCHAR,
      P_SEED_CODE           IN  VARCHAR2
  ) IS
      V_COUNT            NUMBER;
      V_PATTERN_CONVERT  VARCHAR2(20) := 'FM0000000'; -- 7 chữ số
  BEGIN
      -- 1. Nếu không có seed code → trả null
      IF P_SEED_CODE IS NULL THEN
          P_INVOICE_LOOKUP_CODE := NULL;
          RETURN;
      END IF;

      -- 2. Lấy và tăng số thứ tự trong HIS_ORDINAL
      BEGIN
          SELECT COUNT
          INTO   V_COUNT
          FROM   HIS_ORDINAL
          WHERE  TYPE = 26
          AND    BASE = TRIM(P_SEED_CODE)
          FOR UPDATE;

          V_COUNT := V_COUNT + 1;

          UPDATE HIS_ORDINAL
          SET    COUNT = V_COUNT
          WHERE  TYPE = 26
          AND    BASE = TRIM(P_SEED_CODE);

      EXCEPTION
          WHEN NO_DATA_FOUND THEN
              V_COUNT := 1;
              INSERT INTO HIS_ORDINAL
              (
                  TYPE,
                  BASE,
                  COUNT,
                  DESCRIPTION
              )
              VALUES
              (
                  26,
                  TRIM(P_SEED_CODE),
                  V_COUNT,
                  'MÃ TRA CỨU HÓA ĐƠN'
              );
      END;

      -- 3. Sinh mã tra cứu hóa đơn
      P_INVOICE_LOOKUP_CODE :=
          TRIM(P_SEED_CODE) || TO_CHAR(V_COUNT, V_PATTERN_CONVERT);

  END PRO_GET;

END PKG_INVOICE_LOOKUP_CODE;

