DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';         
	--- khong phai menu 
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Thanh toán Kiosk','HIS.Desktop.Plugins.TransactionBillKiosk',1,APP_ID);
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Tạm thu dịch vụ Kiosk','HIS.Desktop.Plugins.DepositServiceKiosk',1,APP_ID);     
	
                                   
END;