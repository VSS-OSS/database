INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('XML.EXPORT.4210.XML3.NGAY_KQ_OPTION','0',
'Cấu hình lấy thông tin ở trường NGAY_KQ ở XML3 đối với Vật tư khi xuất XML4210'|| CHR(13) || CHR(10) ||
'- 0: Lấy theo thời gian kết thúc của y lệnh.' || CHR(13) || CHR(10) ||
'- 1:Lấy theo thời gian kết thúc của y lệnh. Nếu thời gian kết thúc nhỏ hơn thời gian y lệnh thì lấy theo thời gian y lệnh ',
'');
commit;