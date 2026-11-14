update his_patient set cmnd_date = null where length(cmnd_date) <> 14;
update his_patient set cccd_date = null where length(cccd_date) <> 14;
update his_patient set tdl_hein_card_number = null where length(tdl_hein_card_number) <> 15;
update his_patient set CMND_NUMBER = null where length(CMND_NUMBER) <> 9;
update his_patient set CCCD_NUMBER = null where length(CCCD_NUMBER) <> 12;

ALTER TABLE "HIS_RS"."HIS_PATIENT" ADD CONSTRAINT "HIS_PATIENT_CHK2" CHECK (LENGTH(CMND_NUMBER) = 9) ENABLE;
ALTER TABLE "HIS_RS"."HIS_PATIENT" ADD CONSTRAINT "HIS_PATIENT_CHK3" CHECK (LENGTH(CCCD_NUMBER) = 12) ENABLE;
ALTER TABLE "HIS_RS"."HIS_PATIENT" ADD CONSTRAINT "HIS_PATIENT_CHK4" CHECK (LENGTH(TDL_HEIN_CARD_NUMBER) = 15) ENABLE;
ALTER TABLE "HIS_RS"."HIS_PATIENT" ADD CONSTRAINT "HIS_PATIENT_CHK5" CHECK (LENGTH(CMND_DATE) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_PATIENT" ADD CONSTRAINT "HIS_PATIENT_CHK6" CHECK (LENGTH(CCCD_DATE) = 14) ENABLE;