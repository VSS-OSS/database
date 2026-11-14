create or replace PACKAGE PKG_INSERT_CARD AS

  /*
    VERSION: 1.3.0
    MODIFIER: Dunglh
    MODIFY_TIME: 2022-10-03
    DESCRIPTION: Bo sung truong VALID_DATE
  */


  PROCEDURE PRO_EXECUTE(P_CARD IN OUT T_CARD,
                        P_RESULT    OUT NUMBER);

END PKG_INSERT_CARD;

