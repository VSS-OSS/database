ALTER TABLE HIS_TREATMENT
ADD (XML_48H_RESULT NUMBER(2), XML_48H_TIME NUMBER(14), XML_48H_FILE_PATH VARCHAR2(1000), XML_48H_DESC VARCHAR2(4000));

COMMENT ON COLUMN HIS_TREATMENT.XML_48H_RESULT IS 'Ket qua tu dong xuat XML khi benh nhan vao khoa dieu tri du 48 gio (man XML 130). 1: xuat thanh cong. 2: xuat loi. De trong: chua xuat';

COMMENT ON COLUMN HIS_TREATMENT.XML_48H_TIME IS 'Thoi diem ghi ket qua tu dong xuat XML 48 gio lan gan nhat (gio may chu)';

COMMENT ON COLUMN HIS_TREATMENT.XML_48H_FILE_PATH IS 'Duong dan day du cua file XML 48 gio da ghi, chi co khi xuat thanh cong';

COMMENT ON COLUMN HIS_TREATMENT.XML_48H_DESC IS 'Ly do loi khi tu dong xuat XML 48 gio, chi co khi xuat loi';

commit;
