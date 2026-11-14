--Lưu ý: thông thường 4 lệnh dưới đây sẽ chạy được nếu viện chưa có phiếu nhập/xuất bào chế nào
--Tuy nhiên có thể viện đã có rồi (dùng test) thì constraint sẽ ko thể add được

/*
Các bước thực hiện script này như sau
B1: chạy 4 câu lệnh bên dưới
--> nếu thành công --> chuyển sang script tiếp theo
--> nếu thất bại: chạy tiếp B2 & B3
B2. Tạo 1 bản ghi trong his_dispense: thông tin tùy ý nhập sao cũng được --> xem id & dispense_code của dữ liệu tạo ra
B3. Update tất cả phiếu nhập & xuất bào chế vào dispense vừa tạo (nhập id & dispense_code vào ...)
update his_exp_mest set dispense_id = ..., tdl_dispense_code = '...' where exp_mest_type_id = 14;
update his_imp_mest set dispense_id = ..., tdl_dispense_code = '...' where imp_mest_type_id = 14;
*/

ALTER TABLE "HIS_RS"."HIS_EXP_MEST" ADD CONSTRAINT "HIS_EXP_MEST_CHK24" CHECK (CASE WHEN EXP_MEST_TYPE_ID IN (14) THEN DISPENSE_ID ELSE 1 END IS NOT NULL) ENABLE;
ALTER TABLE "HIS_RS"."HIS_EXP_MEST" ADD CONSTRAINT "HIS_EXP_MEST_CHK25" CHECK (CASE WHEN EXP_MEST_TYPE_ID IN (14) THEN TDL_DISPENSE_CODE ELSE '0' END IS NOT NULL) ENABLE;

ALTER TABLE "HIS_RS"."HIS_IMP_MEST" ADD CONSTRAINT "HIS_IMP_MEST_CHK15" CHECK (CASE WHEN IMP_MEST_TYPE_ID IN (14) THEN DISPENSE_ID ELSE 1 END IS NOT NULL) ENABLE;
ALTER TABLE "HIS_RS"."HIS_IMP_MEST" ADD CONSTRAINT "HIS_IMP_MEST_CHK16" CHECK (CASE WHEN IMP_MEST_TYPE_ID IN (14) THEN TDL_DISPENSE_CODE ELSE '0' END IS NOT NULL) ENABLE;

--Coder: Không viết thêm vào script này, đề nghị tạo file mới