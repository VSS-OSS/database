update his_treatment t set t.IN_TIME = (select min(log_time) from v_his_department_tran where treatment_id = t.id and in_out = 1);
update his_treatment t set t.out_TIME = (select max(log_time) from v_his_department_tran where treatment_id = t.id and in_out = 2) where t.is_pause = 1;
--SELECT COUNT(1) FROM his_treatment WHERE IN_TIME IS NULL;
--NEU TON TAI DU LIEU IN_TIME NULL THI SET = CREATE_TIME
--update his_treatment t set t.IN_TIME = t.CREATE_TIME WHERE IN_TIME IS NULL;
ALTER TABLE HIS_TREATMENT  
MODIFY (IN_TIME NOT NULL);
