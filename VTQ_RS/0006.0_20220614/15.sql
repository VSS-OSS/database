create or replace PACKAGE PKG_INSERT_GROUP_GUID AS

  /*
    VERSION: 1.0.0
    MODIFIER: Dunglh
    MODIFY_TIME: 2022-05-31
    DESCRIPTION: Khoi tao package
  */


  PROCEDURE PRO_EXECUTE(P_AMOUNT IN NUMBER,
						P_PLACE_CODE IN VARCHAR2,
                        P_RESULT OUT NUMBER);

END PKG_INSERT_GROUP_GUID;

/

create or replace PACKAGE BODY PKG_INSERT_GROUP_GUID AS

    PROCEDURE PRO_EXECUTE(P_AMOUNT IN NUMBER, P_PLACE_CODE IN VARCHAR2, P_RESULT OUT NUMBER) AS  
		
		
		V_PLACE			VTQ_VISIT_PLACE%ROWTYPE;
		V_COUNT 		NUMBER := 0;
		V_LIMIT 		NUMBER := 10000;
		V_SKIP 			NUMBER := 0;
		
    BEGIN
		SELECT * INTO V_PLACE FROM VTQ_VISIT_PLACE WHERE PMS_PLACE_CODE = P_PLACE_CODE FETCH FIRST ROW ONLY;
		
		IF V_PLACE.ID > 0 AND P_AMOUNT > 0 THEN
			V_COUNT := P_AMOUNT;
			WHILE V_COUNT > 0 
            LOOP        
                IF V_COUNT <= V_LIMIT THEN
                    V_SKIP := V_COUNT;
                ELSE
                    V_SKIP := V_LIMIT;
                END IF;

                FOR i IN 1 .. V_SKIP LOOP
                    INSERT  /*+ APPEND_VALUES */
                    INTO VTQ_GROUP_TICKET 
                        (CREATOR,
                        APP_CREATOR,
                        GROUP_TICKET_CODE,
						EXPORT_TIME,
						COUNT_USED,
						COUNT_TICKET,
						PMS_PLACE_CODE)
                    VALUES 
                        ('PKG_INSERT_GROUP_GUID',
                        'VTQ_RS',
                        LOWER(REGEXP_REPLACE(SYS_GUID(), '(.{8})(.{4})(.{4})(.{4})(.{12})', '\1-\2-\3-\4-\5')),
                        NULL,
                        0,
						0,
                        V_PLACE.PMS_PLACE_CODE);
                END LOOP;
				COMMIT;
                V_COUNT := V_COUNT - V_SKIP;
            END LOOP;
			
            P_RESULT := 1;
		ELSE
			P_RESULT := 0;
		END IF;
		
		COMMIT;
        EXCEPTION
        WHEN OTHERS THEN
            P_RESULT    := 0;
            ROLLBACK;
            RAISE;
    END PRO_EXECUTE;

END PKG_INSERT_GROUP_GUID;