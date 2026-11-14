CREATE OR REPLACE VIEW V_VXB_STAMP
AS SELECT STAM.*,
TITY.TICKET_TYPE_CODE,TITY.TICKET_TYPE_NAME,
POLI.POLICY_CODE,POLI.POLICY_NAME,
LINE.BUS_LINE_CODE,LINE.BUS_LINE_NAME,LINE.LINE_NUMBER,
STOR.THE_ROOM_CODE AS STORE_THE_ROOM_CODE,STOR.THE_ROOM_NAME AS STORE_THE_ROOM_NAME,
MANA.PROVINCE_CODE,MANA.PROVINCE_NAME
    
FROM VXB_STAMP STAM
JOIN VXB_TICKET_TYPE TITY ON STAM.TDL_TICKET_TYPE_ID = TITY.ID
JOIN VXB_POLICY POLI ON STAM.TDL_POLICY_ID = POLI.ID
LEFT JOIN VXB_BUS_LINE LINE ON STAM.BUS_LINE_ID  = LINE.ID
LEFT JOIN VXB_STORE STOR ON STAM.STORE_ID = STOR.ID
LEFT JOIN VXB_MANAGER_OPERATOR MANA ON STAM.MANAGER_ID = MANA.ID;

ALTER VIEW V_VXB_STAMP
ADD CONSTRAINT V_VXB_STAMP_ PRIMARY KEY 
(
  ID 
)
DISABLE;



CREATE OR REPLACE VIEW V_VXB_TICKET
AS SELECT TICK.*,
LINE.BUS_LINE_CODE,LINE.BUS_LINE_NAME,LINE.LINE_NUMBER,LINE.OPERATOR_ID,LINE.MANAGER_ID,
BUS.LICENSE_PLATE,
TRIP.DRIVER_LOGINNAME,TRIP.ATTENDANTER_LOGINNAME,TRIP.BEGIN_TIME,TRIP.END_TIME,
TICKB.STORE_ID,TICKB.PIC_LOGINNAME,TICKB.PIC_USERNAME,
OPER.THE_BRANCH_CODE AS OPERATOR_CODE,OPER.THE_BRANCH_NAME AS OPERATOR_NAME,OPER.PROVINCE_CODE,OPER.PROVINCE_NAME

    
FROM VXB_TICKET TICK
JOIN VXB_BUS_LINE LINE ON TICK.TDL_BUS_LINE_ID = LINE.ID
LEFT JOIN VXB_BUS BUS ON TICK.TDL_BUS_ID = BUS.ID
LEFT JOIN VXB_BUS_TRIP TRIP ON TICK.BUS_TRIP_ID = TRIP.ID
JOIN VXB_TICKET_BOOK TICKB ON TICK.TICKET_BOOK_ID = TICKB.ID
LEFT JOIN VXB_MANAGER_OPERATOR OPER ON LINE.OPERATOR_ID = OPER.ID;

ALTER VIEW V_VXB_TICKET
ADD CONSTRAINT V_VXB_TICKET_ PRIMARY KEY 
(
  ID 
)
DISABLE;


CREATE OR REPLACE VIEW V_VXB_ACTIVITY
AS SELECT ACTI.*,
BUSL.BUS_LINE_CODE,BUSL.BUS_LINE_NAME,BUSL.LINE_NUMBER,BUSL.MANAGER_ID,BUSL.OPERATOR_ID,
BUS.LICENSE_PLATE,
MANA.PROVINCE_CODE,MANA.PROVINCE_NAME

FROM VXB_ACTIVITY ACTI
JOIN VXB_BUS BUS ON ACTI.BUS_ID = BUS.ID
JOIN VXB_BUS_LINE BUSL ON BUS.BUS_LINE_ID = BUSL.ID
LEFT JOIN VXB_MANAGER_OPERATOR MANA ON BUSL.MANAGER_ID = MANA.ID;



ALTER TABLE VXB_SURVEILLANCE_DETAIL 
ADD (VIR_VERIFY_DATE AS ( VERIFY_TIME - MOD(VERIFY_TIME, 1000000) ) VIRTUAL );

CREATE INDEX VXB_SURVEILLANCE_DETAIL_INDEX1 ON VXB_SURVEILLANCE_DETAIL (VIR_VERIFY_DATE);

CREATE INDEX VXB_SURVEILLANCE_DETAIL_INDEX2 ON VXB_SURVEILLANCE_DETAIL (TDL_BUS_LINE_ID);



CREATE VIEW V_VXB_CUSTOMER_STATISTIC
AS select log_date, bus_line_code, bus_line_name, operator_id, sum(nvl(khach_luot,0)) as tong_luot, sum(nvl(khach_thang,0)) as tong_thang, sum(nvl(sai_pham,0)) as tong_saipham
from (
select vir_export_date as log_date, bus_line_code, bus_line_name, operator_id, count(*) as khach_luot, null  as khach_thang, null as sai_pham
from vxb_rs.v_vxb_ticket where vir_export_date is not null
group by vir_export_date, bus_line_code,bus_line_name,operator_id
--order by vir_export_date desc;
union all
select vir_activity_date as log_date, bus_line_code,bus_line_name, operator_id, null as khach_luot, count(*) as khach_thang, null as sai_pham
from vxb_rs.v_vxb_activity --where vir_activity_date between :param1 and :param2
group by vir_activity_date, bus_line_code,bus_line_name,operator_id
--order by vir_activity_date desc;
union all
select dt.vir_verify_date as log_date, line.bus_line_code,line.bus_line_name, line.operator_id, null as khach_luot,null as khach_thang, count(*) as sai_pham
from vxb_rs.vxb_surveillance_detail dt 
join vxb_rs.vxb_bus_line line on dt.tdl_bus_line_id = line.id
where --dt.vir_verify_date between :param1 and :param2 and 
dt.is_invalid = 1
group by dt.vir_verify_date, line.bus_line_code,line.bus_line_name,line.operator_id
)
group by log_date, bus_line_code, bus_line_name, operator_id;



CREATE OR REPLACE VIEW V_VXB_CUSTOMER_STATISTIC
AS select log_date, bus_line_id, bus_line_code, bus_line_name, line_number, operator_id, the_branch_code, the_branch_name, sum(nvl(khach_luot,0)) as tong_luot, sum(nvl(khach_thang,0)) as tong_thang, sum(nvl(sai_pham,0)) as tong_saipham
from (
select tick.vir_export_date as log_date,tick.tdl_bus_line_id as bus_line_id, line.bus_line_code, line.bus_line_name, line.line_number, line.operator_id, oper.the_branch_code, oper.the_branch_name, count(*) as khach_luot, null  as khach_thang, null as sai_pham
from vxb_ticket tick
join vxb_bus_line line on tick.tdl_bus_line_id = line.Id
join vxb_manager_operator oper on line.operator_id = oper.id
where tick.vir_export_date is not null
group by tick.vir_export_date, tick.tdl_bus_line_id, line.bus_line_code, line.bus_line_name, line.line_number, line.operator_id,oper.the_branch_code,oper.the_branch_name
--order by vir_export_date desc;
union all
select acti.vir_activity_date as log_date, bus.bus_line_id, line.bus_line_code, line.bus_line_name, line.line_number, line.operator_id, oper.the_branch_code, oper.the_branch_name, null as khach_luot, count(*) as khach_thang, null as sai_pham
from vxb_activity acti
join vxb_bus bus on acti.bus_id = bus.id
join vxb_bus_line line on bus.bus_line_id = line.Id
join vxb_manager_operator oper on line.operator_id = oper.id
group by acti.vir_activity_date, bus.bus_line_id,line.bus_line_code,line.bus_line_name, line.line_number, line.operator_id, oper.the_branch_code, oper.the_branch_name
--order by vir_activity_date desc;
union all
select dt.vir_verify_date as log_date, dt.tdl_bus_line_id as bus_line_id, line.bus_line_code, line.bus_line_name, line.line_number, line.operator_id, oper.the_branch_code, oper.the_branch_name, null as khach_luot,null as khach_thang, count(*) as sai_pham
from vxb_rs.vxb_surveillance_detail dt 
join vxb_bus_line line on dt.tdl_bus_line_id = line.id
join vxb_manager_operator oper on line.operator_id = oper.id
where dt.is_invalid = 1
group by dt.vir_verify_date, dt.tdl_bus_line_id,line.bus_line_code,line.bus_line_name, line.line_number, line.operator_id, oper.the_branch_code, oper.the_branch_name
)
group by log_date, bus_line_id, bus_line_code, bus_line_name, line_number, operator_id, the_branch_code, the_branch_name;
