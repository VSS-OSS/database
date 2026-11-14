--can chay script ACS_RS 34 file 2.sql truoc
DECLARE
    V_USER   ACS_RS.ACS_USER%ROWTYPE;
    CURSOR C_USER IS
        SELECT * FROM ACS_RS.ACS_USER US WHERE EXISTS (SELECT 1 FROM HIS_EMPLOYEE EM WHERE US.LOGINNAME = EM.LOGINNAME);
BEGIN
    OPEN C_USER;
    LOOP
        FETCH C_USER INTO V_USER;
        EXIT WHEN C_USER%NOTFOUND;
        BEGIN
            UPDATE HIS_EMPLOYEE
                SET
                    TDL_USERNAME = V_USER.USERNAME,
                    TDL_EMAIL = V_USER.EMAIL,
                    TDL_MOBILE = V_USER.MOBILE
            WHERE
                LOGINNAME = V_USER.LOGINNAME;
        END;

    END LOOP;
    CLOSE C_USER;
	COMMIT;
END;