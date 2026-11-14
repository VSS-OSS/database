ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_FILE_NAME VARCHAR2(255) );

ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_SEND_TIME NUMBER(14) );

ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_TIME NUMBER(14) );

ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_RESULT NUMBER(2) );

ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_ERR_NUM NUMBER(19) );

ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_CRT_NUM NUMBER(19) );

ALTER TABLE HIS_TREATMENT 
ADD (XML_PRECHECK_DESC VARCHAR2(4000) );

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_FILE_NAME IS 'Ten tep XML da gui di kiem tra o lan gan nhat — khoa de tra lai ket qua. De trong khi ho so chua he sinh duoc tep hoac chua gui duoc (trang thai 5)';

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_SEND_TIME IS 'Thoi diem gui tep, dinh dang yyyyMMddHHmmss. La moc tinh hai nguong: thoi gian giam dinh toi thieu va han 24 gio';

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_TIME IS 'Thoi diem chot duoc ket luan cho lan kiem nay, dinh dang yyyyMMddHHmmss. Co gia tri khi trang thai la 1, 2, 3 hoac 5. Trang thai 4 de trong vi chua co ket luan';

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_RESULT IS 'Trang thai tong the — xem bang gia tri ben duoi';

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_ERR_NUM IS 'Tong so dong loi tra ve. Chi co y nghia khi trang thai la 1, 2 hoac 3';

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_CRT_NUM IS 'So dong loi o muc nghiem trong. Luon nho hon hoac bang cot so 5';

COMMENT ON COLUMN HIS_TREATMENT.XML_PRECHECK_DESC IS 'Chi tiet loi luu theo hop dong du lieu ben duoi, hoac ly do khong kiem tra duoc';
