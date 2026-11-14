ALTER TABLE HIS_EXP_MEST 
ADD (IS_SENT_SOLD_QTY_ERX NUMBER(2) );

COMMENT ON COLUMN HIS_EXP_MEST.IS_SENT_SOLD_QTY_ERX IS '1- đã cập nhật, 2- cập nhật lỗi số lượng bán sang hệ thống đơn thuốc quốc gia';
