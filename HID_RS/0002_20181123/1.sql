ALTER TABLE HID_PERSON 
ADD (BRANCH_CODE VARCHAR2(6) );

ALTER TABLE HID_PERSON 
ADD (BRANCH_NAME VARCHAR2(100) );

COMMENT ON COLUMN HID_PERSON.BRANCH_CODE IS 'Ma theo dang ky bhyt';

COMMENT ON COLUMN HID_PERSON.BRANCH_NAME IS 'Don vi y te tao ra du lieu ho so nay';

update hid_person set branch_code = '34002', branch_name = 'Bệnh Viện Đa Khoa Thành Phố Thái Bình'; --set tat ca du lieu cu

ALTER TABLE HID_PERSON  
MODIFY (BRANCH_CODE NOT NULL);