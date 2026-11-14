--CHAY TAY: cap nhat cho bang service va xoa cac bang xxx_service_type

update his_service a set
a.service_code = (select b.bed_service_type_code from his_bed_service_type b where b.service_id = a.id fetch first row only),
a.service_name = (select b.bed_service_type_name from his_bed_service_type b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from his_bed_service_type c where c.id = (select b.PARENT_ID from his_bed_service_type b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from his_bed_service_type b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from his_bed_service_type b where b.service_id = a.id fetch first row only)
where a.service_type_id = 8;

update his_service a set
a.service_code = (select b.DIIM_SERVICE_TYPE_code from HIS_DIIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.DIIM_SERVICE_TYPE_name from HIS_DIIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_DIIM_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_DIIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_DIIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_DIIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 3;

update his_service a set
a.service_code = (select b.ENDO_SERVICE_TYPE_code from HIS_ENDO_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.ENDO_SERVICE_TYPE_name from HIS_ENDO_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_ENDO_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_ENDO_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_ENDO_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_ENDO_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 9;

update his_service a set
a.service_code = (select b.FUEX_SERVICE_TYPE_code from HIS_FUEX_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.FUEX_SERVICE_TYPE_name from HIS_FUEX_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_FUEX_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_FUEX_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_FUEX_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_FUEX_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 5;

update his_service a set
a.service_code = (select b.OTHER_SERVICE_TYPE_code from HIS_OTHER_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.OTHER_SERVICE_TYPE_name from HIS_OTHER_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_OTHER_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_OTHER_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_OTHER_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_OTHER_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 12;

update his_service a set
a.service_code = (select b.PAAN_SERVICE_TYPE_code from HIS_PAAN_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.PAAN_SERVICE_TYPE_name from HIS_PAAN_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_PAAN_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_PAAN_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_PAAN_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_PAAN_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 15;

update his_service a set
a.service_code = (select b.SUIM_SERVICE_TYPE_code from HIS_SUIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.SUIM_SERVICE_TYPE_name from HIS_SUIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_SUIM_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_SUIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_SUIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_SUIM_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 10;

update his_service a set
a.service_code = (select b.TEST_SERVICE_TYPE_code from HIS_TEST_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.TEST_SERVICE_TYPE_name from HIS_TEST_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_TEST_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_TEST_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_TEST_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_TEST_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 2;

update his_service a set
a.service_code = (select b.REHA_SERVICE_TYPE_code from HIS_REHA_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.REHA_SERVICE_TYPE_name from HIS_REHA_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_REHA_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_REHA_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_REHA_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_REHA_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 13;

update his_service a set
a.service_code = (select b.EXAM_SERVICE_TYPE_code from HIS_EXAM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.EXAM_SERVICE_TYPE_name from HIS_EXAM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_EXAM_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_EXAM_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_EXAM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_EXAM_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.SPECIALITY_CODE = (select b.SPECIALITY_CODE from HIS_EXAM_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 1;

update his_service a set
a.service_code = (select b.MISU_SERVICE_TYPE_code from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.MISU_SERVICE_TYPE_name from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_MISU_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PTTT_GROUP_ID = (select b.PTTT_GROUP_ID from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PTTT_METHOD_ID = (select b.PTTT_METHOD_ID from HIS_MISU_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 4;

update his_service a set
a.service_code = (select b.SURG_SERVICE_TYPE_code from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.SURG_SERVICE_TYPE_name from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_SURG_SERVICE_TYPE c where c.id = (select b.PARENT_ID from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PTTT_GROUP_ID = (select b.PTTT_GROUP_ID from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.PTTT_METHOD_ID = (select b.PTTT_METHOD_ID from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only),
a.ICD_CM_ID = (select b.ICD_CM_ID from HIS_SURG_SERVICE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 11;

update his_service a set
a.service_code = (select b.MEDICINE_TYPE_code from HIS_MEDICINE_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.MEDICINE_TYPE_name from HIS_MEDICINE_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_MEDICINE_TYPE c where c.id = (select b.PARENT_ID from HIS_MEDICINE_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_MEDICINE_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_MEDICINE_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 6;

update his_service a set
a.service_code = (select b.MATERIAL_TYPE_code from HIS_MATERIAL_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.MATERIAL_TYPE_name from HIS_MATERIAL_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_MATERIAL_TYPE c where c.id = (select b.PARENT_ID from HIS_MATERIAL_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_MATERIAL_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_MATERIAL_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 7;

update his_service a set
a.service_code = (select b.BLOOD_TYPE_code from HIS_BLOOD_TYPE b where b.service_id = a.id fetch first row only),
a.service_name = (select b.BLOOD_TYPE_name from HIS_BLOOD_TYPE b where b.service_id = a.id fetch first row only),
a.PARENT_ID = (select c.service_id from HIS_BLOOD_TYPE c where c.id = (select b.PARENT_ID from HIS_BLOOD_TYPE b where b.service_id = a.id fetch first row only)),
a.IS_LEAF = (select b.IS_LEAF from HIS_BLOOD_TYPE b where b.service_id = a.id fetch first row only),
a.NUM_ORDER = (select b.NUM_ORDER from HIS_BLOOD_TYPE b where b.service_id = a.id fetch first row only)
where a.service_type_id = 14;


--KIEM TRA SAU KHI UPDATE
SELECT COUNT(1) FROM HIS_SERVICE WHERE SERVICE_CODE IS NULL; -- PHAI = 0
--TRUONG HOP > 0 THI KIEM TRA NGUYEN NHAN
--XEM CAC DICH VU BI NULL THUOC LOAI NAO
SELECT DISTINCT SERVICE_TYPE_ID FROM HIS_SERVICE WHERE SERVICE_CODE IS NULL; --SO SANH ID TRONG BANG SERV_TYPE
--VD SERVER TEST TON TAI SERVICE THUOC LOAI MAU KO CO DU LIEU TRONG BANG BLOOD_TYPE
SELECT * FROM HIS_BLOOD_TYPE WHERE SERVICE_ID IN (SELECT ID FROM HIS_SERVICE WHERE SERVICE_CODE IS NULL); --RA NULL
--TRUONG HOP NAY THI THUC HIEN XOA CAC SERVICE THUA DI, 
--CHU Y CO THE DINH DANG DEN CAC BANG LIEN QUAN NHU: SERE_SERV, SERVICE_PATY, HEIN_SERVICE_PRICE...
--GOI KHOAKN VAO XU LY
DELETE FROM HIS_SERVICE WHERE SERVICE_CODE IS NULL;
DELETE FROM HIS_SERVICE_PATY A WHERE EXISTS (SELECT 1 FROM HIS_SERVICE B WHERE B.ID = A.SERVICE_ID
AND B.SERVICE_CODE IS NULL);

--SAU KHI DA DAM BAO K CON SERVICE NAO CO SERVICE_CODE NULL THI TA BO SUNG CONSTRAINT CHO CHAT CHE
ALTER TABLE HIS_SERVICE  
MODIFY (SERVICE_CODE NOT NULL);

ALTER TABLE HIS_SERVICE  
MODIFY (SERVICE_NAME NOT NULL);

DROP SEQUENCE HIS_BED_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_DIIM_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_ENDO_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_FUEX_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_OTHER_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_PAAN_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_SUIM_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_TEST_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_REHA_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_EXAM_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_MISU_SERVICE_TYPE_SEQ;
DROP SEQUENCE HIS_SURG_SERVICE_TYPE_SEQ;

DROP TABLE HIS_DIIM_SERVICE_TYPE;
DROP TABLE HIS_ENDO_SERVICE_TYPE;
DROP TABLE HIS_FUEX_SERVICE_TYPE;
DROP TABLE HIS_OTHER_SERVICE_TYPE;
DROP TABLE HIS_PAAN_SERVICE_TYPE;
DROP TABLE HIS_EXAM_SERVICE_TYPE;
DROP TABLE HIS_MISU_SERVICE_TYPE;
DROP TABLE HIS_SURG_SERVICE_TYPE;

