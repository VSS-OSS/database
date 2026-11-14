INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.PACS.PATIENT_INFO.UPDATE_OPTION','1',
'Cấu hình cách thức cập nhật thông tin bệnh nhân bên hệ thống PACS'|| CHR(13) || CHR(10) ||
'- 1: Sử dụng bản tin ORM, và chỉ gửi lại thông tin của các y lệnh chưa xử lý' || CHR(13) || CHR(10) ||
'- 2: Sử dụng bản tin ADTA08, và luôn gửi không quan tâm bệnh nhân có y lệnh chưa xử lý hay không.' || CHR(13) || CHR(10) ||
'- Khác 1,2: Không cập nhật','');