--chạy tay: chú ý

--thêm constraint cho 2 bảng, constraint này có thể đã được thêm từ version 162 (10.sql)
--nếu đã được thêm thành công từ bản 162 thì sẽ bị lỗi đã tồn tại --> ko sao
--nếu bị lỗi do dữ liệu không hợp lệ, thì chạy đoạn (***) sau đó add lại constraint
ALTER TABLE HIS_EXP_MEST_MEDICINE
ADD CONSTRAINT HIS_EXP_MEST_MEDICINE_CHK15 CHECK 
(((IS_DELETE IS NULL OR IS_DELETE <> 1) AND EXP_MEST_ID IS NOT NULL AND MEDICINE_ID IS NOT NULL AND TDL_MEDI_STOCK_ID IS NOT NULL AND TDL_MEDICINE_TYPE_ID IS NOT NULL) OR (IS_DELETE = 1 AND EXP_MEST_ID IS NULL AND MEDICINE_ID IS NULL AND TDL_MEDI_STOCK_ID IS NULL AND TDL_MEDICINE_TYPE_ID IS NULL))
ENABLE;

ALTER TABLE HIS_EXP_MEST_MATERIAL
ADD CONSTRAINT HIS_EXP_MEST_MATERIAL_CHK15 CHECK 
(((IS_DELETE IS NULL OR IS_DELETE <> 1) AND EXP_MEST_ID IS NOT NULL AND MATERIAL_ID IS NOT NULL AND TDL_MEDI_STOCK_ID IS NOT NULL AND TDL_MATERIAL_TYPE_ID IS NOT NULL) OR (IS_DELETE = 1 AND EXP_MEST_ID IS NULL AND MATERIAL_ID IS NULL AND TDL_MEDI_STOCK_ID IS NULL AND TDL_MATERIAL_TYPE_ID IS NULL))
ENABLE;


--(***) xử lý dữ liệu lỗi 
--cho bảng his_exp_mest_medicine
update his_exp_mest_medicine set EXP_MEST_ID = null, MEDICINE_ID=null,TDL_MEDI_STOCK_ID=null,TDL_MEDICINE_TYPE_ID=null where IS_DELETE = 1;

--cho bảng his_exp_mest_material
update his_exp_mest_material set EXP_MEST_ID = null, MATERIAL_ID=null,TDL_MEDI_STOCK_ID=null,TDL_MATERIAL_TYPE_ID=null where IS_DELETE = 1;



-- không viết tiếp vào script này