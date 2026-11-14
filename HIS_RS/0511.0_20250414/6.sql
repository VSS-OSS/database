CREATE OR REPLACE TRIGGER HIS_RS.HIS_MATERIAL_BEAN_4 FOR UPDATE ON HIS_MATERIAL_BEAN
COMPOUND TRIGGER
    TYPE T_BEAN IS TABLE OF HIS_MATERIAL_BEAN%ROWTYPE;
  /*-------------------------------------------------------------
    Biến package-level của trigger: tồn tại trong suốt 1 câu lệnh
  -------------------------------------------------------------*/
    L_NEW_BEANS   T_BEAN := T_BEAN ();
    V_NEW_BEAN    HIS_MATERIAL_BEAN%ROWTYPE;

  /*-------------------------------------------------------------
    BEFORE STATEMENT – khởi tạo
  -------------------------------------------------------------*/
    BEFORE STATEMENT IS BEGIN
        L_NEW_BEANS.DELETE;         -- bảo đảm rỗng
    END BEFORE STATEMENT;

  /*-------------------------------------------------------------
    BEFORE EACH ROW – kiểm tra nghiệp vụ & chuẩn bị record tách
  -------------------------------------------------------------*/
    BEFORE EACH ROW IS BEGIN
    ----------------------------------------------------------------
    -- 1. Kiểm soát đổi phiếu xuất
    ----------------------------------------------------------------
    --DANG THUOC 1 PHIEU XUAT THI KHONG CHO PHEP UPDATE SANG PHIEU XUAT KHAC
    --DUOC PHEP UPDATE VE NULL (XOA PHIEU XUAT)
        IF
            (:OLD.EXP_MEST_MATERIAL_ID IS NOT NULL AND :NEW.EXP_MEST_MATERIAL_ID IS NOT NULL AND :OLD.EXP_MEST_MATERIAL_ID <>:NEW.EXP_MEST_MATERIAL_ID )
        THEN
            RAISE ACCESS_INTO_NULL;
        END IF;

    ----------------------------------------------------------------
    -- 2. Kiểm soát bean đã thuộc lệnh xuất
    ----------------------------------------------------------------
    --TRUONG HOP BEAN DA THUOC LENH XUAT
    --CHI CHO PHEP TACH BEAN HOAC UNLOCK BEAN HOAC SUA THONG TIN KHONG PHAI GIA, VAT, SO LUONG, TDL_IS_SALE_EQUAL_IMP_PRICE
    --KHONG PHAI 2 TRUONG HOP TREN THI LOI

        IF (:OLD.EXP_MEST_MATERIAL_ID IS NOT NULL ) THEN
            IF NOT ( (:NEW.IS_ACTIVE = 1 AND :NEW.EXP_MEST_MATERIAL_ID IS NULL ) OR (:NEW.DETACH_AMOUNT IS NOT NULL ) ) THEN
                IF (:NEW.TDL_MATERIAL_IMP_PRICE <>:OLD.TDL_MATERIAL_IMP_PRICE )
                    OR (:NEW.TDL_MATERIAL_IMP_VAT_RATIO <>:OLD.TDL_MATERIAL_IMP_VAT_RATIO )
                    OR (:NEW.AMOUNT <>:OLD.AMOUNT )
                    OR ( (:NEW.TDL_IS_SALE_EQUAL_IMP_PRICE IS NULL OR :NEW.TDL_IS_SALE_EQUAL_IMP_PRICE <> 1 ) AND (:OLD.TDL_IS_SALE_EQUAL_IMP_PRICE IS NOT NULL AND :OLD.TDL_IS_SALE_EQUAL_IMP_PRICE = 1 ) )
                    OR ( (:NEW.TDL_IS_SALE_EQUAL_IMP_PRICE IS NOT NULL AND :NEW.TDL_IS_SALE_EQUAL_IMP_PRICE = 1 ) AND (:OLD.TDL_IS_SALE_EQUAL_IMP_PRICE IS NULL OR :OLD.TDL_IS_SALE_EQUAL_IMP_PRICE <> 1 ) )
                THEN
                    RAISE CASE_NOT_FOUND;
                END IF;
            END IF;
        END IF;

    ----------------------------------------------------------------
    -- 3. MOS chiếm dụng bean
    ----------------------------------------------------------------
    --SUA IS_ACTIVE TU 1 VE 0 (MOS CHIEM DUNG BEAN)

        IF ( (:NEW.IS_ACTIVE IS NULL OR :NEW.IS_ACTIVE <> 1 ) AND (:OLD.IS_ACTIVE = 1 ) ) AND (:NEW.IS_USE = 1 ) THEN
            :NEW.IS_USE := NULL;
        END IF;
    --IS_ACTIVE <> 1 VA KHONG SUA IS_ACTIVE

        IF ( (:NEW.IS_ACTIVE IS NULL OR :NEW.IS_ACTIVE <> 1 ) AND (:OLD.IS_ACTIVE IS NULL OR :OLD.IS_ACTIVE <> 1 ) ) THEN
      --TRUONG HOP 2 TIEN TRINH MOS CUNG CHIEM DUNG BEAN (TIEN TRINH DEN SAU SE CHET)
            IF (:NEW.IS_USE = 1 ) THEN
                RAISE INVALID_NUMBER;
            END IF;
      --TRUONG HOP TACH BEAN CHI CHO PHEP KHI SUA PHIEU XUAT (PHAI CO EXP_MEST_MATERIAL)
            IF (:NEW.DETACH_AMOUNT IS NOT NULL AND :OLD.EXP_MEST_MATERIAL_ID IS NULL AND :OLD.SESSION_KEY IS NULL ) THEN
                RAISE COLLECTION_IS_NULL;
            END IF;
        END IF;

    ----------------------------------------------------------------
    -- 4. Xử lý tách bean – chỉ gom, chưa insert
    ----------------------------------------------------------------

        IF :NEW.DETACH_AMOUNT IS NOT NULL THEN
            IF (:NEW.DETACH_KEY IS NULL ) THEN
                RAISE CURSOR_ALREADY_OPEN;
            END IF;
            IF (:NEW.DETACH_AMOUNT >=:OLD.AMOUNT ) THEN
                RAISE DUP_VAL_ON_INDEX;
            END IF; --BANG CUNG REJECT

            V_NEW_BEAN.MATERIAL_ID := :OLD.MATERIAL_ID;
            V_NEW_BEAN.MEDI_STOCK_ID := :OLD.MEDI_STOCK_ID;
            V_NEW_BEAN.APP_CREATOR := :OLD.APP_CREATOR;
            V_NEW_BEAN.APP_MODIFIER := :OLD.APP_MODIFIER;
            V_NEW_BEAN.GROUP_CODE := :OLD.GROUP_CODE;
            V_NEW_BEAN.SOURCE_ID := :OLD.ID;
            V_NEW_BEAN.IS_TH := :OLD.IS_TH;
            V_NEW_BEAN.IS_CK := :OLD.IS_CK;
            V_NEW_BEAN.IS_USE := :OLD.IS_USE;
            V_NEW_BEAN.SESSION_KEY := :OLD.SESSION_KEY;
            V_NEW_BEAN.SESSION_TIME := :OLD.SESSION_TIME;
            V_NEW_BEAN.TDL_MATERIAL_TYPE_ID := :OLD.TDL_MATERIAL_TYPE_ID;
            V_NEW_BEAN.TDL_MATERIAL_IS_ACTIVE := :OLD.TDL_MATERIAL_IS_ACTIVE;
            V_NEW_BEAN.TDL_MATERIAL_IMP_PRICE := :OLD.TDL_MATERIAL_IMP_PRICE;
            V_NEW_BEAN.TDL_MATERIAL_IMP_VAT_RATIO := :OLD.TDL_MATERIAL_IMP_VAT_RATIO;
            V_NEW_BEAN.TDL_MATERIAL_IMP_TIME := :OLD.TDL_MATERIAL_IMP_TIME;
            V_NEW_BEAN.TDL_MATERIAL_EXPIRED_DATE := :OLD.TDL_MATERIAL_EXPIRED_DATE;
            V_NEW_BEAN.TDL_IS_SALE_EQUAL_IMP_PRICE := :OLD.TDL_IS_SALE_EQUAL_IMP_PRICE;
            V_NEW_BEAN.TDL_SERVICE_ID := :OLD.TDL_SERVICE_ID;
            V_NEW_BEAN.TDL_MATERIAL_MAX_REUSE_COUNT := :OLD.TDL_MATERIAL_MAX_REUSE_COUNT;
            V_NEW_BEAN.TDL_PACKAGE_NUMBER := :OLD.TDL_PACKAGE_NUMBER;
            V_NEW_BEAN.EXP_MEST_MATERIAL_ID := :OLD.EXP_MEST_MATERIAL_ID;
            V_NEW_BEAN.IS_ACTIVE := 0;
            V_NEW_BEAN.CREATOR := :NEW.MODIFIER;
            V_NEW_BEAN.AMOUNT := :NEW.DETACH_AMOUNT;
            V_NEW_BEAN.DETACH_KEY := :NEW.DETACH_KEY;
       /* Tạo bản ghi mới và đưa vào collection */
            L_NEW_BEANS.EXTEND;
            L_NEW_BEANS(L_NEW_BEANS.LAST) := V_NEW_BEAN;

       /* Cập nhật bản ghi gốc */
            :NEW.AMOUNT :=:OLD.AMOUNT -:NEW.DETACH_AMOUNT;
            :NEW.DETACH_AMOUNT := NULL;
            :NEW.DETACH_KEY := NULL;
        END IF;

    END BEFORE EACH ROW;

  /*-------------------------------------------------------------
    AFTER EACH ROW – (không cần dùng, nhưng để trống nếu thích)
  -------------------------------------------------------------*/
    AFTER EACH ROW IS BEGIN
        NULL;
    END AFTER EACH ROW;

  /*-------------------------------------------------------------
    AFTER STATEMENT – bulk insert toàn bộ bản ghi mới
  -------------------------------------------------------------*/
    AFTER STATEMENT IS BEGIN
        IF L_NEW_BEANS.COUNT > 0 THEN
            FORALL I IN 1..L_NEW_BEANS.COUNT
                INSERT INTO HIS_MATERIAL_BEAN VALUES L_NEW_BEANS ( I );
        END IF;
    END AFTER STATEMENT;
END HIS_MATERIAL_BEAN_4;
/