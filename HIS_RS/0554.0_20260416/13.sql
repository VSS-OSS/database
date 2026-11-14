ALTER TABLE HIS_DHST 
ADD (O2 NUMBER(19,2) );

ALTER TABLE HIS_DHST 
ADD (FIO2 NUMBER(19,2) );

ALTER TABLE HIS_DHST 
ADD (GCS NUMBER(5) );

ALTER TABLE HIS_DHST 
ADD (LOC NUMBER(2) );

ALTER TABLE HIS_DHST 
ADD (AVPU NUMBER(2) );

COMMENT ON COLUMN HIS_DHST.O2 IS 'Luu luong O2 (L/min)';

COMMENT ON COLUMN HIS_DHST.FIO2 IS 'Phan tram FIO2 (%)';

COMMENT ON COLUMN HIS_DHST.GCS IS 'Diem Glasgow Coma Scale (3–15)';

COMMENT ON COLUMN HIS_DHST.LOC IS 'Muc do y thuc - 1: Tinh tao, 2: Lo mo, 3:U am, 4: Nua hon me, 5: Hon me';

COMMENT ON COLUMN HIS_DHST.AVPU IS 'Thang AVPU - 1: A - Tinh tao(Alert), 2: V - Dap ung loi noi(Voice), 3: Dap ung dau(Pain), 4: U - Khong dap ung(Unresponsive)';

