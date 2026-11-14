ALTER TABLE HIS_HOLIDAY_POLICIES 
ADD (IS_WARNING_APPOINTMENT NUMBER(1) );

COMMENT ON COLUMN HIS_HOLIDAY_POLICIES.IS_WARNING_APPOINTMENT IS 'Co canh bao khi hen kham trungngay nay. 1 = bat canh bao; 0 hoac null = khong canh bao';
