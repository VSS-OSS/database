--CHAY TAY: TAO SEQUENCE NHAM SINH BARCODE PHUC VU DROP BANG TEST_SERVICE_REQ

--neu da ton tai HIS_SERVICE_REQ_SEQ_5 thi can drop di de tao moi
--drop sequence HIS_SERVICE_REQ_SEQ_5;
create sequence HIS_SERVICE_REQ_SEQ_5;


SELECT HIS_TEST_SERVICE_REQ_SEQ_5.NEXTVAL FROM DUAL; --lay gia tri replace vao buoc nhay cua cau lenh alter ben duoi (100056840)

--4 cau lenh sau can duoc chay lan luot tung cau lenh 1, KHONG BOI DEN chay 1 lan
alter sequence HIS_SERVICE_REQ_SEQ_5 increment by 100056840; --gan buoc nhay cho sequence
select HIS_SERVICE_REQ_SEQ_5.NEXTVAL from dual;
alter sequence HIS_SERVICE_REQ_SEQ_5 increment by 1;--gan lai buoc nhay = 1 
select HIS_SERVICE_REQ_SEQ_5.NEXTVAL from dual;