create or replace PACKAGE        PKG_CHECK_SIMULTANEITY AS
    -- Khai báo Procedure
    PROCEDURE PRO_CHECK_CONFLIG_TIME_JSON (
        P_FROM_TIME             IN NUMBER,
        P_TO_TIME               IN NUMBER,
        P_REQ_LIST              IN TT_REQ_ROW,
        P_PATIENT_CONFLICT_CUR  OUT SYS_REFCURSOR,
        P_DOCTOR_CONFLICT_CUR   OUT SYS_REFCURSOR
    );
END PKG_CHECK_SIMULTANEITY;
