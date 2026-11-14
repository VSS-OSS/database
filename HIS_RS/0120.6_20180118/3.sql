--chay tay: xu ly trường bed_code phuc vu xuat xml theo 4210
--CHẠY TỪNG CÂU LỆNH, KHỐI CÂU LỆNH

ALTER TABLE HIS_BED ADD (BED_CODE VARCHAR2(4) ); --Nếu bị lỗi do db đã có trường này thì không sao cả VÀ BỎ QUA TOÀN BỘ SCRIPT NÀY

--BỎ QUA TOÀN BỘ NẾU CÂU LỆNH ALTER TRÊN THẤT BẠI DO ĐÃ TỒN TẠI TRƯỜNG BED_CODE
UPDATE HIS_BED SET BED_CODE = ID WHERE BED_CODE IS NULL; --UPDATE TẠM ĐỂ SET NOT NULL. NẾU BỊ LỖI THÌ GỌI KHOAKN

ALTER TABLE HIS_BED MODIFY (BED_CODE NOT NULL);

alter table HIS_BED modify (BED_NAME invisible);
alter table HIS_BED modify (BED_ROOM_ID invisible);
alter table HIS_BED modify (BED_TYPE_ID invisible);
alter table HIS_BED modify (BED_NAME visible);
alter table HIS_BED modify (BED_ROOM_ID visible);
alter table HIS_BED modify (BED_TYPE_ID visible);

