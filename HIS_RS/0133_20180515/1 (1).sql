--chay tay

ALTER TABLE HIS_SERE_SERV_EXT 
ADD (NUMBER_OF_FILM NUMBER(19) );

COMMENT ON COLUMN HIS_SERE_SERV_EXT.NUMBER_OF_FILM IS 'So luong film su dung khi xu ly dich vu CDHA';

CREATE OR REPLACE VIEW V_HIS_SERE_SERV_2
AS SELECT SESE.*,
SEUN.SERVICE_UNIT_CODE,SEUN.SERVICE_UNIT_NAME,
SERE.REQUEST_DEPARTMENT_ID,SERE.INTRUCTION_TIME,SERE.FINISH_TIME,SERE.REQUEST_LOGINNAME,SERE.REQUEST_USERNAME,SERE.EXECUTE_LOGINNAME,SERE.EXECUTE_USERNAME,SERE.ICD_CODE,SERE.ICD_NAME,SERE.TRACKING_ID,
DEPA.BHYT_CODE AS REQUEST_BHYT_CODE,
MEDI.MEDICINE_REGISTER_NUMBER,MEDI.TDL_BID_GROUP_CODE AS MEDICINE_BID_GROUP_CODE,MEDI.TDL_BID_PACKAGE_CODE AS MEDICINE_BID_PACKAGE_CODE,MEDI.TDL_BID_NUMBER AS MEDICINE_BID_NUMBER,MEDI.TDL_BID_YEAR AS MEDICINE_BID_YEAR,
METY.ACTIVE_INGR_BHYT_CODE,METY.ACTIVE_INGR_BHYT_NAME,METY.CONCENTRA,METY.MEDICINE_USE_FORM_ID,
MUFO.MEDICINE_USE_FORM_CODE,MUFO.MEDICINE_USE_FORM_NAME,
MATE.TDL_BID_GROUP_CODE AS MATERIAL_BID_GROUP_CODE,MATE.TDL_BID_PACKAGE_CODE AS MATERIAL_BID_PACKAGE_CODE,MATE.TDL_BID_NUMBER AS MATERIAL_BID_NUMBER,MATE.TDL_BID_YEAR AS MATERIAL_BID_YEAR,
(CASE WHEN SESE.MEDICINE_ID IS NOT NULL THEN
(SELECT C.TUTORIAL
FROM HIS_EXP_MEST B
JOIN HIS_EXP_MEST_MEDICINE C ON B.ID = C.EXP_MEST_ID AND C.MEDICINE_ID = SESE.MEDICINE_ID
WHERE B.SERVICE_REQ_ID = SESE.SERVICE_REQ_ID FETCH FIRST ROWS ONLY) END) AS TUTORIAL,
ME.MACHINE_CODE,ME.MACHINE_NAME,ME.MACHINE_GROUP_CODE,ME.SERIAL_NUMBER,ME.SOURCE_CODE,
EXT.BED_CODE_LIST,EXT.MACHINE_ID,EXT.CONCLUDE,EXT.DESCRIPTION,EXT.NUMBER_OF_FILM
FROM HIS_SERE_SERV SESE
JOIN HIS_SERVICE_UNIT SEUN ON SESE.TDL_SERVICE_UNIT_ID = SEUN.ID
JOIN HIS_SERVICE_REQ SERE ON SESE.SERVICE_REQ_ID = SERE.ID
JOIN HIS_DEPARTMENT DEPA ON SERE.REQUEST_DEPARTMENT_ID = DEPA.ID
LEFT JOIN HIS_SERE_SERV_EXT EXT ON EXT.SERE_SERV_ID = SESE.ID
LEFT JOIN HIS_MACHINE ME ON EXT.MACHINE_ID = ME.ID
LEFT JOIN HIS_MEDICINE MEDI ON SESE.MEDICINE_ID = MEDI.ID
LEFT JOIN HIS_MEDICINE_TYPE METY ON METY.ID = MEDI.MEDICINE_TYPE_ID
LEFT JOIN HIS_MEDICINE_USE_FORM MUFO ON METY.MEDICINE_USE_FORM_ID = MUFO.ID
LEFT JOIN HIS_MATERIAL MATE ON SESE.MATERIAL_ID = MATE.ID
WHERE (SESE.SERVICE_REQ_ID IS NOT NULL AND (SESE.IS_DELETE IS NULL OR SESE.IS_DELETE <> 1));

ALTER VIEW V_HIS_SERE_SERV_2
ADD CONSTRAINT V_HIS_SERE_SERV_2_ PRIMARY KEY 
(
  ID 
)
DISABLE;

--update du lieu phuc vu set not null
--chuyen kho
update his_exp_mest exp set  exp.req_room_id = (select room_id from v_his_medi_stock where id = exp.imp_medi_stock_id), exp.req_department_id = (select department_id from v_his_medi_stock where id = exp.imp_medi_stock_id) where exp_mest_type_id = 3 and (req_room_id is null or req_department_id is null);

--xuat khac, tra ncc, ban
update his_exp_mest exp set exp.req_room_id = (select room_id from v_his_medi_stock where id = exp.medi_stock_id), exp.req_department_id = (select department_id from v_his_medi_stock where id = exp.medi_stock_id) where exp_mest_type_id in (4,8,10) and (req_room_id is null or req_department_id is null);

--phieu linh
--cap nhat neu chua co req_room_id
update his_exp_mest exp set exp.req_room_id = 
(select b.req_room_id from his_exp_mest b where b.aggr_exp_mest_id = exp.id and b.req_room_id is not null fetch first row only) 
where exp_mest_type_id in (7) and exp.req_room_id is null;
--cap nhat neu da co req_room_id
update his_exp_mest exp set exp.req_department_id = (select department_id from his_room where id = exp.req_room_id) where exp_mest_type_id in (7) and exp.req_room_id is not null and exp.req_department_id is null;


--neu 2 lenh duoi day van bi loi thi bao tiencb de xu ly
ALTER TABLE HIS_EXP_MEST  MODIFY (REQ_ROOM_ID NOT NULL);

ALTER TABLE HIS_EXP_MEST  MODIFY (REQ_DEPARTMENT_ID NOT NULL);

