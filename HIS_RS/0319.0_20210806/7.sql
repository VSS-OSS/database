ALTER TABLE HIS_OTHER_PAY_SOURCE 
ADD (IS_PAID_ALL NUMBER(19) );

ALTER TABLE HIS_OTHER_PAY_SOURCE 
ADD (IS_NOT_FOR_TREATMENT NUMBER(19) );

COMMENT ON COLUMN HIS_OTHER_PAY_SOURCE.IS_PAID_ALL IS '1: Trong truong hop BHYT thi nguon se chi tra toan bo chi phi (ke ca phan BHYT dong chi tra). Khac: Trong truong hop BHYT thi nguon chi chi tra phan BN phai tra (ko tra phan BHYT dong chi tra)';

COMMENT ON COLUMN HIS_OTHER_PAY_SOURCE.IS_NOT_FOR_TREATMENT IS '1: Khong cho phep gan cho ho so (his_treatment), chi cho phep gan cho tung dich vu cu the';
