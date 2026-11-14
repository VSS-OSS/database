CREATE OR REPLACE TRIGGER HIS_SERE_SERV_9
FOR INSERT OR UPDATE ON HIS_SERE_SERV
COMPOUND TRIGGER

  TYPE t_num  IS TABLE OF NUMBER  INDEX BY VARCHAR2(64);
  TYPE t_flag IS TABLE OF BOOLEAN INDEX BY VARCHAR2(64);

  v_used_delta     t_num;   -- delta AMOUNT_USED (tong da dung: paid + unpaid)
  v_prepaid_delta  t_num;   -- delta AMOUNT_PREPAID_USED (phan tra truoc)
  v_cap            t_num;   -- AMOUNT_PREPAID (tran tra truoc), nap 1 lan/key
  v_run            t_num;   -- running AMOUNT_PREPAID_USED (baseline + da phan bo trong statement)
  v_loaded         t_flag;  -- da nap baseline cho key chua

  FUNCTION mk_key(pkg NUMBER, svc NUMBER) RETURN VARCHAR2 IS
  BEGIN
    RETURN TO_CHAR(pkg) || '|' || TO_CHAR(svc);
  END;

  PROCEDURE add_delta(p IN OUT t_num, k VARCHAR2, v NUMBER) IS
  BEGIN
    IF p.EXISTS(k) THEN p(k) := p(k) + v; ELSE p(k) := v; END IF;
  END;

  PROCEDURE load_baseline(k VARCHAR2, pkg NUMBER, svc NUMBER) IS
    l_cap NUMBER; l_used NUMBER;
  BEGIN
    IF v_loaded.EXISTS(k) THEN RETURN; END IF;
    BEGIN
      SELECT NVL(AMOUNT_PREPAID,0), NVL(AMOUNT_PREPAID_USED,0)
        INTO l_cap, l_used
        FROM HIS_PATIENT_PACKAGE_DT
       WHERE PATIENT_PACKAGE_ID = pkg AND SERVICE_ID = svc;
    EXCEPTION WHEN NO_DATA_FOUND THEN
      l_cap := 0; l_used := 0;            -- khong co dong dinh muc -> coi nhu het suat tra truoc
    END;
    v_cap(k)    := l_cap;
    v_run(k)    := l_used;
    v_loaded(k) := TRUE;
  END;

  -- Phan bo 1 dong vao goi: tinh co paid theo suat tra truoc con lai, cong delta cong them
  PROCEDURE allocate_row(pkg NUMBER, svc NUMBER, amt NUMBER, paid OUT NUMBER) IS
    k VARCHAR2(64) := mk_key(pkg, svc);
  BEGIN
    load_baseline(k, pkg, svc);
    add_delta(v_used_delta, k, NVL(amt,0));            -- tong da dung: luon cong
    IF v_run(k) + NVL(amt,0) <= v_cap(k) THEN          -- ca dong lot tron vao phan tra truoc con lai
      paid := 1;
      v_run(k) := v_run(k) + NVL(amt,0);
      add_delta(v_prepaid_delta, k, NVL(amt,0));
    ELSE
      paid := 0;                                       -- tran -> ca dong tinh used thuong
    END IF;
  END;

  PROCEDURE reverse_row(pkg NUMBER, svc NUMBER, amt NUMBER, old_paid NUMBER) IS
    k VARCHAR2(64) := mk_key(pkg, svc);
  BEGIN
    add_delta(v_used_delta, k, - NVL(amt,0));
    IF NVL(old_paid,0) = 1 THEN
      add_delta(v_prepaid_delta, k, - NVL(amt,0));
    END IF;
  END;

  BEFORE STATEMENT IS
  BEGIN
    v_used_delta.DELETE;
    v_prepaid_delta.DELETE;
    v_cap.DELETE;
    v_run.DELETE;
    v_loaded.DELETE;
  END BEFORE STATEMENT;

  BEFORE EACH ROW IS
    l_paid NUMBER;
  BEGIN
    IF INSERTING THEN
      IF :NEW.PATIENT_PACKAGE_ID IS NOT NULL THEN
        allocate_row(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID, :NEW.AMOUNT, l_paid);
        :NEW.IS_PATIENT_PACKAGE_PAID := l_paid;
      END IF;
    ELSIF UPDATING THEN
      -- Chi phan bo moi (va tinh lai co) khi doi goi va khong phai xoa
      IF NVL(:NEW.IS_DELETE,0) <> 1
         AND :NEW.PATIENT_PACKAGE_ID IS NOT NULL
         AND NVL(:OLD.PATIENT_PACKAGE_ID,-1) <> NVL(:NEW.PATIENT_PACKAGE_ID,-1) THEN
        allocate_row(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID, :NEW.AMOUNT, l_paid);
        :NEW.IS_PATIENT_PACKAGE_PAID := l_paid;
      END IF;
    END IF;
  END BEFORE EACH ROW;

  AFTER EACH ROW IS
  BEGIN
    IF UPDATING THEN
      IF NVL(:NEW.IS_DELETE,0) = 1 AND :OLD.PATIENT_PACKAGE_ID IS NOT NULL THEN
        -- Hoan/huy luot: tra lai dung cot theo co cu da luu
        reverse_row(:OLD.PATIENT_PACKAGE_ID, :OLD.SERVICE_ID, :OLD.AMOUNT,
                    :OLD.IS_PATIENT_PACKAGE_PAID);
      ELSIF NVL(:OLD.PATIENT_PACKAGE_ID,-1) <> NVL(:NEW.PATIENT_PACKAGE_ID,-1)
            AND :OLD.PATIENT_PACKAGE_ID IS NOT NULL THEN
        -- Doi goi: tra lai goi cu (goi moi da cong o BEFORE EACH ROW)
        reverse_row(:OLD.PATIENT_PACKAGE_ID, :OLD.SERVICE_ID, :OLD.AMOUNT,
                    :OLD.IS_PATIENT_PACKAGE_PAID);
      END IF;
    END IF;
  END AFTER EACH ROW;

   AFTER STATEMENT IS
    k VARCHAR2(64); pkg NUMBER; svc NUMBER; sep PLS_INTEGER;
    v_amt NUMBER; v_used NUMBER;
    l_used_d NUMBER; l_prepaid_d NUMBER;
  BEGIN
    k := v_used_delta.FIRST;
    WHILE k IS NOT NULL LOOP
      sep := INSTR(k,'|');
      pkg := TO_NUMBER(SUBSTR(k,1,sep-1));
      svc := TO_NUMBER(SUBSTR(k,sep+1));

      l_used_d    := v_used_delta(k);
      l_prepaid_d := CASE WHEN v_prepaid_delta.EXISTS(k)
                          THEN v_prepaid_delta(k) ELSE 0 END;   -- tinh trong PL/SQL

      UPDATE HIS_PATIENT_PACKAGE_DT
         SET AMOUNT_USED         = NVL(AMOUNT_USED,0)         + l_used_d,
             AMOUNT_PREPAID_USED = NVL(AMOUNT_PREPAID_USED,0) + l_prepaid_d
       WHERE PATIENT_PACKAGE_ID = pkg AND SERVICE_ID = svc
       RETURNING AMOUNT, AMOUNT_USED INTO v_amt, v_used;

      IF SQL%ROWCOUNT > 0 AND v_amt IS NOT NULL AND v_used > v_amt THEN
        RAISE_APPLICATION_ERROR(-20801,
          'Vuot dinh muc goi (pkg='||pkg||', svc='||svc||', used='||v_used||'/'||v_amt||')');
      END IF;

      k := v_used_delta.NEXT(k);
    END LOOP;
  END AFTER STATEMENT;

END HIS_SERE_SERV_9;