
INSERT INTO TVB_SCREEN(SCREEN_NAME, SCREEN_LINK, ICON, IS_MENU, IS_ANONYMOUS) 
VALUES ('Bệnh viện','/vss_hospital/HospitalScreen',61682,1,0);


INSERT INTO TVB_SCREEN_LANGUAGE (SCREEN_ID, LANGUAGE_CODE, SCREEN_NAME) 
SELECT S.ID,'vi','Bệnh viện' FROM TVB_SCREEN S 
WHERE S.SCREEN_LINK = '/vss_hospital/HospitalScreen' fetch first rows only;

INSERT INTO TVB_SCREEN_LANGUAGE (SCREEN_ID, LANGUAGE_CODE, SCREEN_NAME) 
SELECT S.ID,'en','Hospital' FROM TVB_SCREEN S 
WHERE S.SCREEN_LINK = '/vss_hospital/HospitalScreen' fetch first rows only;

COMMIT;