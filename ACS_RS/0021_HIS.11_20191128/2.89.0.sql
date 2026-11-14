DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';         
-- la menu
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('In kết quả xét nghiệm theo hợp đồng','HIS.Desktop.Plugins.KskContractTestResultPrint','xet-nghiem.png',1,(SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'KSK'),APP_ID,1);
                                   
END;