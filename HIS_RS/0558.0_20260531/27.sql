CREATE OR REPLACE TRIGGER HIS_SERE_SERV_9
FOR INSERT OR UPDATE OR DELETE ON HIS_SERE_SERV
COMPOUND TRIGGER

  TYPE t_delta IS TABLE OF NUMBER INDEX BY VARCHAR2(64);
  v_used_delta  t_delta;
  v_paid_delta  t_delta;

  PROCEDURE add_delta(p IN OUT t_delta, k VARCHAR2, v NUMBER) IS
  BEGIN
    IF p.EXISTS(k) THEN p(k) := p(k) + v; ELSE p(k) := v; END IF;
  END;

  FUNCTION mk_key(pkg NUMBER, svc NUMBER) RETURN VARCHAR2 IS
  BEGIN RETURN TO_CHAR(pkg) || '|' || TO_CHAR(svc); END;

  AFTER EACH ROW IS
  BEGIN
    IF INSERTING AND :NEW.PATIENT_PACKAGE_ID IS NOT NULL THEN
      add_delta(v_used_delta, mk_key(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID), 1);
      IF NVL(:NEW.IS_PATIENT_PACKAGE_PAID,0) = 1 THEN
        add_delta(v_paid_delta, mk_key(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID), 1);
      END IF;

    ELSIF DELETING AND :OLD.PATIENT_PACKAGE_ID IS NOT NULL THEN
      add_delta(v_used_delta, mk_key(:OLD.PATIENT_PACKAGE_ID, :OLD.SERVICE_ID), -1);
      IF NVL(:OLD.IS_PATIENT_PACKAGE_PAID,0) = 1 THEN
        add_delta(v_paid_delta, mk_key(:OLD.PATIENT_PACKAGE_ID, :OLD.SERVICE_ID), -1);
      END IF;

    ELSIF UPDATING THEN
      IF NVL(:OLD.PATIENT_PACKAGE_ID,-1) <> NVL(:NEW.PATIENT_PACKAGE_ID,-1) THEN
        IF :OLD.PATIENT_PACKAGE_ID IS NOT NULL THEN
          add_delta(v_used_delta, mk_key(:OLD.PATIENT_PACKAGE_ID, :OLD.SERVICE_ID), -1);
          IF NVL(:OLD.IS_PATIENT_PACKAGE_PAID,0) = 1 THEN
            add_delta(v_paid_delta, mk_key(:OLD.PATIENT_PACKAGE_ID, :OLD.SERVICE_ID), -1);
          END IF;
        END IF;
        IF :NEW.PATIENT_PACKAGE_ID IS NOT NULL THEN
          add_delta(v_used_delta, mk_key(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID), 1);
          IF NVL(:NEW.IS_PATIENT_PACKAGE_PAID,0) = 1 THEN
            add_delta(v_paid_delta, mk_key(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID), 1);
          END IF;
        END IF;
      ELSIF :NEW.PATIENT_PACKAGE_ID IS NOT NULL
            AND NVL(:OLD.IS_PATIENT_PACKAGE_PAID,0) <> NVL(:NEW.IS_PATIENT_PACKAGE_PAID,0) THEN
        IF NVL(:NEW.IS_PATIENT_PACKAGE_PAID,0) = 1 THEN
          add_delta(v_paid_delta, mk_key(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID), 1);
        ELSE
          add_delta(v_paid_delta, mk_key(:NEW.PATIENT_PACKAGE_ID, :NEW.SERVICE_ID), -1);
        END IF;
      END IF;
    END IF;
  END AFTER EACH ROW;

  AFTER STATEMENT IS
    k VARCHAR2(64); pkg NUMBER; svc NUMBER; sep PLS_INTEGER;
    v_amt NUMBER; v_used NUMBER; v_prepaid NUMBER; v_prepaid_used NUMBER;
  BEGIN
    k := v_used_delta.FIRST;
    WHILE k IS NOT NULL LOOP
      sep := INSTR(k,'|');
      pkg := TO_NUMBER(SUBSTR(k,1,sep-1));
      svc := TO_NUMBER(SUBSTR(k,sep+1));
      UPDATE HIS_PATIENT_PACKAGE_DT
         SET AMOUNT_USED = NVL(AMOUNT_USED,0) + v_used_delta(k)
       WHERE PATIENT_PACKAGE_ID = pkg AND SERVICE_ID = svc
       RETURNING AMOUNT, AMOUNT_USED INTO v_amt, v_used;
      IF SQL%ROWCOUNT > 0 AND v_amt IS NOT NULL AND v_used > v_amt THEN
        RAISE_APPLICATION_ERROR(-20801,
          'Vuot dinh muc goi (pkg='||pkg||', svc='||svc||', used='||v_used||'/'||v_amt||')');
      END IF;
      k := v_used_delta.NEXT(k);
    END LOOP;

    k := v_paid_delta.FIRST;
    WHILE k IS NOT NULL LOOP
      sep := INSTR(k,'|');
      pkg := TO_NUMBER(SUBSTR(k,1,sep-1));
      svc := TO_NUMBER(SUBSTR(k,sep+1));
      UPDATE HIS_PATIENT_PACKAGE_DT
         SET AMOUNT_PREPAID_USED = NVL(AMOUNT_PREPAID_USED,0) + v_paid_delta(k)
       WHERE PATIENT_PACKAGE_ID = pkg AND SERVICE_ID = svc
       RETURNING AMOUNT_PREPAID, AMOUNT_PREPAID_USED INTO v_prepaid, v_prepaid_used;
      IF SQL%ROWCOUNT > 0 AND v_prepaid_used > NVL(v_prepaid,0) THEN
        RAISE_APPLICATION_ERROR(-20802,
          'Vuot so luot tra truoc (pkg='||pkg||', svc='||svc||', '||v_prepaid_used||'/'||v_prepaid||')');
      END IF;
      k := v_paid_delta.NEXT(k);
    END LOOP;
  END AFTER STATEMENT;
END HIS_SERE_SERV_9;

