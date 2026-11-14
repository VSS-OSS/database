--------------------------------------------------------
--  DDL for Table TMT_MISS
--------------------------------------------------------

  CREATE TABLE "TMT_RS"."TMT_MISS" 
   (	"ID" NUMBER(19,0), 
	"CREATE_TIME" NUMBER(14,0), 
	"MODIFY_TIME" NUMBER(14,0), 
	"CREATOR" VARCHAR2(50 BYTE), 
	"MODIFIER" VARCHAR2(50 BYTE), 
	"APP_CREATOR" VARCHAR2(50 BYTE), 
	"APP_MODIFIER" VARCHAR2(50 BYTE), 
	"IS_ACTIVE" NUMBER(2,0) DEFAULT 1, 
	"IS_DELETE" NUMBER(2,0) DEFAULT 0, 
	"GROUP_CODE" VARCHAR2(50 BYTE), 
	"TRANSACTION_CODE" VARCHAR2(12 BYTE), 
	"IS_RECREATE" NUMBER(2,0), 
	"DESCRIPTION" VARCHAR2(500 BYTE)
   ) SEGMENT CREATION DEFERRED 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "TMT_RS" ;

   COMMENT ON COLUMN "TMT_RS"."TMT_MISS"."IS_RECREATE" IS '1-Da tao lai thanh cong';
--------------------------------------------------------
--  DDL for Index TMT_MISS_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "TMT_RS"."TMT_MISS_PK" ON "TMT_RS"."TMT_MISS" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "TMT_RS" ;
--------------------------------------------------------
--  DDL for Index TMT_MISS_INDEX1
--------------------------------------------------------

  CREATE INDEX "TMT_RS"."TMT_MISS_INDEX1" ON "TMT_RS"."TMT_MISS" ("TRANSACTION_CODE") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "TMT_RS" ;
--------------------------------------------------------
--  Constraints for Table TMT_MISS
--------------------------------------------------------

  ALTER TABLE "TMT_RS"."TMT_MISS" ADD CONSTRAINT "TMT_MISS_PK" PRIMARY KEY ("ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "TMT_RS"  ENABLE;
  ALTER TABLE "TMT_RS"."TMT_MISS" MODIFY ("TRANSACTION_CODE" NOT NULL ENABLE);
  ALTER TABLE "TMT_RS"."TMT_MISS" MODIFY ("ID" NOT NULL ENABLE);

CREATE SEQUENCE TMT_MISS_SEQ;
