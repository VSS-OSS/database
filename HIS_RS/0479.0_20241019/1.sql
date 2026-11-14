ALTER TABLE HIS_SERVICE 
ADD (EMR_FORM_CODES VARCHAR2(200) );

COMMENT ON COLUMN HIS_SERVICE.EMR_FORM_CODES IS 'Danh sach ma phieu vo benh an phan cach nhau boi dau phay.';
