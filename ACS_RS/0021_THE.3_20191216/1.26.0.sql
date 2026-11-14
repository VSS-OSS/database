DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'THE';         
        -- la menu
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Dịch vụ khám','THE.Desktop.Plugins.DkkService','dich-vu.png',1,NULL,APP_ID,1);
				
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Bệnh viện','DKK.Desktop.Plugins.DkkHospital','benh-vien.png',1,NULL,APP_ID,1);     

		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Yêu cầu khôi phục pin','THE.Desktop.Plugins.CosCreateResetPin','mat-khau.png',1,NULL,APP_ID,1);  
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Phòng khám','THE.Desktop.Plugins.DkkRoom','kham.png',1,NULL,APP_ID,1);  
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Đối tượng khám','THE.Desktop.Plugins.DkkPatientType','benh-nhan.png',1,NULL,APP_ID,1); 
		
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Duyệt yêu cầu khôi phục pin','THE.Desktop.Plugins.CosApproveVerifyResetPin','mat-khau.png',1,NULL,APP_ID,1);
		
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Danh sách đăng ký khám','THE.Desktop.Plugins.DkkRegister','tiep-don.png',1,NULL,APP_ID,1);
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Duyệt yêu cầu sửa thông tin chủ thẻ','COS.Desktop.Plugins.UpdatePeopleInfoApprove','chu-the.png',1,NULL,APP_ID,1);
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Duyệt yêu cầu khóa/mở khóa thẻ','COS.Desktop.Plugins.UpdateReqApproveChangeLock','mo-khoa.png',1,NULL,APP_ID,1);
		
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Thiết lập khám','THE.Desktop.Plugins.DkkPtrs','thiet-lap.png',1,NULL,APP_ID,1);
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Yêu cầu khóa thẻ','THE.Desktop.Plugins.CosUpdateReqLock','khoa.png',1,NULL,APP_ID,1);	
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Yêu cầu mở khóa thẻ','THE.Desktop.Plugins.CosUpdateReqUnLock','mo-khoa.png',1,NULL,APP_ID,1);	
        --- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Yêu cầu sửa thông tin chủ thẻ','COS.Desktop.Plugins.CosUpdateReqPeopleInfo',1,APP_ID);
END;        








