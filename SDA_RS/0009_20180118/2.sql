--kiểm tra số lượng sau khi insert 
select count(1) from SDA_DISTRICT; -- phai bằng 709

--tăng sequence
DECLARE
V_ID NUMBER;
BEGIN
	FOR I IN 1..1973 LOOP
		SELECT SDA_DISTRICT_SEQ.NEXTVAL INTO V_ID FROM DUAL;
	END LOOP;
END;