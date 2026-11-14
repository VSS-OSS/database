
create or replace PACKAGE BODY PKG_INSERT_CARD AS

    PROCEDURE PRO_EXECUTE(P_CARD IN OUT T_CARD, P_RESULT    OUT NUMBER) AS  
    V_COUNT NUMBER := 0;
    V_LIMIT NUMBER := 10000;
    V_START NUMBER := 1;
    V_SKIP NUMBER := 0;
    BEGIN
        V_COUNT := P_CARD.COUNT;
        IF V_COUNT > 0 THEN
            WHILE V_COUNT > 0 
            LOOP        
                IF V_COUNT <= V_LIMIT THEN
                    V_SKIP := V_COUNT;
                ELSE
                    V_SKIP := V_LIMIT;
                END IF;

                FORALL i IN V_START .. (V_START + V_SKIP - 1)
                    INSERT  /*+ APPEND_VALUES */
                    INTO COS_CARD 
                        (CREATOR,
                        APP_CREATOR,
                        CARD_CODE,
                        CARD_NUMBER,
                        SERVICE_CODE,
                        CARD_STT_ID,
                        CARD_PACKAGE_ID,
						BANK_CODE,
                        IS_ANONYMOUS,
						IS_SOFT_CARD,
                        VALID_DATE)
                    VALUES 
                        (P_CARD(i).CREATOR,
                        P_CARD(i).APP_CREATOR,
                        P_CARD(i).CARD_CODE,
                        P_CARD(i).CARD_NUMBER,
                        P_CARD(i).SERVICE_CODE,
                        P_CARD(i).CARD_STT_ID,
                        P_CARD(i).CARD_PACKAGE_ID,
						P_CARD(i).BANK_CODE,
                        P_CARD(I).IS_ANONYMOUS,
                        P_CARD(I).IS_SOFT_CARD,
                        P_CARD(I).VALID_DATE);
                V_COUNT := V_COUNT - V_LIMIT;                
                V_START := V_START + V_LIMIT;
            END LOOP;
            P_RESULT := 1;
        ELSE
            P_CARD := NULL;
            P_RESULT    := 0;
        END IF;
		COMMIT;
        EXCEPTION
        WHEN OTHERS THEN
            P_CARD := NULL;
            P_RESULT    := 0;
            ROLLBACK;
            RAISE;
    END PRO_EXECUTE;

END PKG_INSERT_CARD;