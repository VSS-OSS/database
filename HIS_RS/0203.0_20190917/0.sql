--bo sung ban va 201.2
--cau lenh duoi day co the bi loi da ton tai (ko sao)

ALTER TABLE HIS_SERE_SERV_EXT 
ADD (BACTERIAL_CULTIVATION_RESULT VARCHAR2(2) );

COMMENT ON COLUMN HIS_SERE_SERV_EXT.BACTERIAL_CULTIVATION_RESULT IS 'Ket qua nuoi cay vi khuan (trong truong hop dv khang sinh do). 0: am tinh, 1: duong tinh';

--khong viet tiep vao script nay