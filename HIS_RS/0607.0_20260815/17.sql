ALTER TABLE HIS_SERVICE 
ADD (IS_BLOCK_HOSPITALIZE NUMBER(2) );


COMMENT ON COLUMN HIS_SERVICE.IS_BLOCK_HOSPITALIZE IS 'Bat buoc hoan thanh cac dich vu ky thuat duoc cau hinh "Chan nhap vien" truoc khi xu tri nhap vien tai man Xu ly kham. 1 = Bat, khac 1 = Tat';
commit;