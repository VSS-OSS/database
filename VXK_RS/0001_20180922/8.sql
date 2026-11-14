ALTER TABLE VXK_LOCATION 
ADD (PATH VARCHAR2(100) );

COMMENT ON COLUMN VXK_LOCATION.PATH IS 'Duong dan cha con';

drop table "VXK_RS"."VXK_ROUTE";
drop sequence "VXK_RS"."VXK_ROUTE_SEQ";
drop sequence "VXK_RS"."VXK_ROUTE_SEQ_3";

ALTER TABLE VXK_JOURNEY 
ADD (LENGTH NUMBER(19, 2) );

ALTER TABLE VXK_JOURNEY 
ADD (HOUR NUMBER(19, 2) );

COMMENT ON COLUMN VXK_JOURNEY.LENGTH IS 'Chieu dai quang duong tinh theo km';

COMMENT ON COLUMN VXK_JOURNEY.HOUR IS 'Thoi gian di chuyen tinh theo gio';

ALTER TABLE "VXK_RS"."VXK_JOURNEY" ADD CONSTRAINT "VXK_JOURNEY_CHK5" CHECK (LENGTH > 0) ENABLE;
ALTER TABLE "VXK_RS"."VXK_JOURNEY" ADD CONSTRAINT "VXK_JOURNEY_CHK6" CHECK (HOUR > 0) ENABLE;

alter table VXK_LOCATION modify (ADDRESS invisible);
alter table VXK_LOCATION modify (PROVINCE_NAME invisible);
alter table VXK_LOCATION modify (DISTRICT_NAME invisible);
alter table VXK_LOCATION modify (COMMUNE_NAME invisible);
alter table VXK_LOCATION modify (IS_STATION invisible);
alter table VXK_LOCATION modify (ADDRESS visible);
alter table VXK_LOCATION modify (PROVINCE_NAME visible);
alter table VXK_LOCATION modify (DISTRICT_NAME visible);
alter table VXK_LOCATION modify (COMMUNE_NAME visible);
alter table VXK_LOCATION modify (IS_STATION visible);


ALTER TABLE VXK_JOURNEY 
DROP COLUMN HOUR;

